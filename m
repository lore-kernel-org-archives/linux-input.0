Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495787;
	b=vWZDWtUSDL+gwjWbCsLrXMgdnrAjvZq42jhJGAWAdaJjueNL6ybfF3+lSlG3KEyF8X/T
	 Fmn4TYp9JLWpNnfE2DSQsf1ttmQm39WXHpQ2dCpED2qvJTMWr0N2BooUB7t7lhHW3/HMH
	 GhUgIPhT9ZY0cVNtbjLuiU509l9h6gkmfj6DHRuD5rCfsV/3DazBVI94fy65EVP7EJEVs
	 2ig64o7IZ8wRB2nJ88XRf1Ngi+gDtaHjCkYRzlvgYX/0DA+Xt2u2TKUUX+yx8GZ2YGkef
	 XusfL1bdzyTs3e31KIE+P5HDZyM5aDTcyP0Fx5/36303kRo7YYNzJ+NnyhBS4WPkkUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495787;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=nvS9fHPbVl95KjsnIXHrexbla+by7mrlHGYjrMjiIvM=;
	b=4DD4oN0XXeYCXJII7Lnl5Im8fMyQGcWG9eS2hDjLzYXZGoaptGCwSG/GI/l4RKqS8z8y
	 NQSpVS+Oie5zdLSEB66BSzqoklvQdDPhApXcVGrvJHT9oQJOejaWwAWwVdO6Auww9pxtH
	 QN7tsKMFoaieRP4RClCIf2GoMP4apPzWz9//T+2GWNp8wdc/lvtBxed0ELr5O0sx32luR
	 l6mLHqbr58XM0r1k+q9OvbSvR8f7ktB1XknipV7lYtDadTM/TlGNPPRVvb3LqdA8COzGa
	 6QUGnc6ZFXCU7FZ/1da+3KjH/Wrl6Wuy5HHGiXjLRvVDl/Jwg/XqhdKBo7F365xw2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Kx8nku2b;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB44606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 22:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Kx8nku2b
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2F0301320F7A;
	Mon, 28 Dec 2026 23:09:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798495776;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nvS9fHPbVl95KjsnIXHrexbla+by7mrlHGYjrMjiIvM=;
	b=Kx8nku2bnv9F9VJEIm+1WQooqAdQkvTKggGojcdiuDzf6Fw3RSh5xmZs32ND5gmqhwb0s9
	U14kIo1C51EJIaHpefrAQU6BXKPvZJNfKtdcF1aRLCjOv0brQIXQPbSL04Fn82GkWDuJqf
	A6Y5OYgL8bLOgIz8JAG7Td3EhbVX/d68LXBuV3D4cgT7bOaWBP4deHtJfGSQ6feci4BsS3
	IVylnrJzX8ui6xWJtC0Qq5yqcadV3jBNoPhdZzW1LHDlnrdymjymJLUcLPIph1N5BjN0Ra
	JLPpY679z+wZJi6ciuEyTLgqc4zCCpeEYLkjZJ1ZGlnh97grFRTAz4WeDoraag==
From: Nikolas Koesling <nikolas@koesling.info>
To: linux-input@vger.kernel.org, Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Aryan Sinha <sinha.aryan03@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH v4] HID: pulsar: print errors with %pe
Date: Mon, 28 Dec 2026 23:09:30 +0100
Message-ID: <FtaRrI7WS1ust0JamQlJcQ@koesling.info>
In-Reply-To: <20261226172234.4666-1-sinha.aryan03@gmail.com>
References: <20261226172234.4666-1-sinha.aryan03@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

>       - that series also added one new error print in exec_cmd(), converted
>         that also. Rest is same as v3, so I have kept the Reviewed-by of
>         Nikolas. Please tell me if that is not ok.

still looks good to me, so the Reviewed-by is ok.

Thanks
Nikolas



