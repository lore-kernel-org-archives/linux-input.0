Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812846;
	b=v+kMbSGgU5SQ6FBntXtOEjFn45CMSIOe6hR71Ms2wyP15SCChIEZMBctWt4p6VG4oYPn
	 9++E6a9/gHlEzr8ju/u7/5zz7nJ/m33x41/L5dqgbpQNTdY63Bid/Q35AUsI0u47nnMF/
	 SCuh5w7MLVeqnz1Mn0T41efhWhJsBQc/CSbriFmIwcGUoduHrChzZF1u7UzrR7DyTHiLA
	 mCtnaCc5Q8XFv/+kvzSOa/Fvqlrwy4ZYav8b/6M9rtgDZFrmbAVjlMFcXkYZRw3xygmPv
	 eLNrcuiqFx7/itk8hG8EycSl78SWT6hMc3MbfOOLTXUz9Yg9n09x+aN8ev99wdYBFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812846;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=vZovw+bm9y45l7LJ9JYHh/CJkbm8fNipvVee/eEonEk=;
	b=Txoc7Mc7UtNabCIWSlQ/NYeMOvqBoy+yfMUy7DFCGspyApgeBic9YyEVk590edZPldVC
	 TRTgP41gl8PdjggZB1hQH4M063v4vg8ZOTjh0A05sdz8SBNocqFv3laG5zSy7W/BFxDqq
	 ew+OuAijloDbxcGlOjsU3XgdF1s3GvDMJwX9F8nCUFcziycEeOK6QMF1fuKZq2+aVvySf
	 xRuu2YEm5bqaswzgOPJchZdN4F9ea0tfvlGDVqZlv1Fcqy6pSsHjPugM9sTv/lnWGfEFZ
	 7JeJwscNIFMKUpyzRB9y9+ckT8rRFw3ubyzvezpPag3iEHbKhNlfF316lSKx3TDtVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Q0NL37Yp;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6215606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6215606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Q0NL37Yp
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59E611320F7E;
	Fri, 01 Jan 2027 15:13:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798812837;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vZovw+bm9y45l7LJ9JYHh/CJkbm8fNipvVee/eEonEk=;
	b=Q0NL37Yp5m+VY0Oqlqcmq/0QGcb42Edb/oK2A12rQTN/CKw+GyWExCPWbrocqW89BlOcgm
	33mIi2SNLOH/AIGJQuomQVki+KycCwZSadgQBXp+b3kUDBB3O0iBtwmJWsWIYm8Y7EMD81
	lj7eVRlL/AsSwM8a3pEWSNUCGkW1H0Uf3iNWVe7AvVCkjgE66fy2RTCW1XHljuU44rYE/M
	wPuvLnDNS2vSO/uN5cap9udxh8VukMXiFVf7clUY+iBUdoa8XoMODGlzuiyc3PHssL4IEO
	P/W8gt4NIzpKozWA9m/ienbfuHiDibLmTc+f3mh7vBhsmVIHTwy5IXMuAhgekQ==
From: Nikolas Koesling <nikolas@koesling.info>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 pcw1658@gmail.com
Cc: linux-input@vger.kernel.org, Chanwoo Park <pcw1658@gmail.com>
Subject:
 Re: [PATCH] HID: pulsar: return static power_supply properties before USB EP0
 transfer
Date: Fri, 01 Jan 2027 15:13:51 +0100
Message-ID: <dp9QX9qLSpC8iNu7FoEn2w@koesling.info>
In-Reply-To: <20270101-hid-pulsar-static-props-v1-1-bf5ab806bbc8@gmail.com>
References: <20270101-hid-pulsar-static-props-v1-1-bf5ab806bbc8@gmail.com>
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

Hi Chanwoo,

thanks for the patch, it looks good to me.

> POWER_SUPPLY_PROP_ONLINE, POWER_SUPPLY_PROP_SCOPE, and
> POWER_SUPPLY_PROP_MODEL_NAME are immutable once the device is probed and do
> not depend on live battery telemetry. Returning them before read_power()
> eliminates unnecessary USB EP0 traffic whenever userspace (e.g. UPower or
> sysfs polling) enumerates battery attributes.

Battery readings are already cached (5s status, 60s power data), and userspace
usually reads the static and dynamic properties together. So there is little
USB traffic to save when the attributes are enumerated.

The real benefit is that static properties no longer block on USB I/O or fail
because of it. 

Reviewed-by: Nikolas Koesling <nikolas@koesling.info>

Thanks,
Nikolas



