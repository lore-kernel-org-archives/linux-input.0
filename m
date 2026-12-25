Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189449;
	b=NQMe65U9YhR5P2HP17lc0RcJLcGIpeE3tRwL1Wkwxa2mD3agz7fXkAt1xGeQBMKTXvN6
	 Fgc0Suh3Eg7o9iS/Rc65TWCxLvP9HLgT4f7vhkdIUsYMTUMKMhAp5OJsLi54SH8Oq9i9I
	 T+kkcxK/BgLPJ1Z0g91mT9qJk1CFfK0/EfZE7IJLP7fh2EmeuE2P16csStt7M69O0GJeI
	 owYLET0dwsHYIk53NbEbrUUgWXdgQBbqk6aDL8I2M9PrAaH9OMQMeC7BLA5ZYP+eLik04
	 Y3RokqJzKp/oGBAQdi4xen972nXMeZ16hHsDd/eyxEFECSfPuh+Bt/C52DhbrQcRs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189449;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=SNg+xqo8nzCjn3wbQhT7M1sld+fV+Lfv85dNa1xxWEk=;
	b=ZSqZBhzHtb8K29vp7SztOrcC3FVnsYrm83QuVifVMHoTdQXpX00eW0chCCUXQF90o6/Z
	 9taV+cpsHQnGek/hY643XQLy3N2KBUocYzPtywFjSKqOZY5uH1chdzqNeWHvp5SnY99+3
	 hOlNCYBChZEjJD6JrkMx9xxgm0vyqkYMXy9BYHikAaZFCZLlj7LwLLQpG6tS9lnE1Qr/V
	 bDFh/KGkDxAE6iZ2BIoM7tiueuXmmI+DQF34NT8To3tXJhztd+5nomF5VMeFkzRbwIYfo
	 ICUPq8sit/i4oFG2cVOoGLlrIm54HXJbX+tdqgsAHFPyaS6LNDxKzB4YhMey8Dhchfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=ZSx0Geeb;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39340606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39340606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=ZSx0Geeb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798189447; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=SNg+xqo8nzCjn3wbQhT7M1sld+fV+Lfv85dNa1xxWEk=;
 b=ZSx0GeebLIWcw8YBoC39OWEJw2xYzJtp1QxTu+m0rPXDga5OSJte9owyEsadRuqGUIlTF
 +hnLti07BMARpJ87PR8BAOOVxWHipt5sNsPbMWIHUV1l1r0elQxfzsvEOxtFTjN6kzmLqgf
 7waT8fJcIU3czZO27PEkBv6GXoI/sMsntwMEZYNOPI5Qko1rJIV/zvjgdaGwcgwt8Z9sQ8j
 ElQNaGam1P4ye9ddf73iLmTjQ2UDg079pjW4KGAhizQve6IF2EL8MYNcGgNo/Xu5+ggyAEY
 WKqsGgg0ueX5k46xJeCVUfslGqy8JwJuys0jEnif6oghq1iSYkc7s5+HfT7Q==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1DX-AIkwcC8sIWc-ZvsN;
	Fri, 25 Dec 2026 09:04:03 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 06:03:59 -0300
Message-Id: <DNTOYGD5KFJC.1C2D3W1YJ0L5H@schn.dev>
Cc: "Stefan Ghetu" <stefanghetu9@gmail.com>, <stefan.ghetu@nxp.com>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/4] HID: hp: Request the charging status before the
 battery level
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-2-brian@bmak.me>
In-Reply-To: <20261224033418.3235929-2-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s-UJGmSJs9
X-smtpcorp-track: btmrA9YMgXtg.ka5hApD3rclU.OTK9hAuz200

Tested on the HyperX Cloud III Wireless, thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
Tested-by: Sofia Schneider <sofia@schn.dev>
