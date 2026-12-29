Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.211.194.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575301;
	b=jZmRjP2gk5yS/gY5esTHQR62D/7vI8iEr1cwBVL41Heq/hTe7UelZQFDWbeg1QcGgGnD
	 Fj2bzKe6Tt79p69ctzh2asiVKfP4FCKwk0gfYpuKURFm74YmNlOrnq7C+0QkZP9C7Hard
	 gueHpzvljyRdkfMRINb4Jjb9fN7BbtUeUWLDN4YsEByTq+SNoiGsOaqHkJ6/bl6BhIPPP
	 xWdsPi0kmmu/qta+aP8DHn+if29Z18IpFpf0LkZomlXMIy2uVLa0ih1qxl+LhXddRwB/o
	 zMdtV5RIZi08dqz1paEkbLjNlVh6EJ0FYkv/1Dm9kqdu69JrgoCNnoG+0fc3sP9ZGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575301;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=Y8w79M8teu+/VAidzqh/TAVcwHyKNh+jKuCBBFSaSjQ=;
	b=4E+D7FfPyMrC8tjNjFXIg2scH+mqN/B8qTTFxhSeYjAoPhKFyqO6xH0srFwFo5U7Zpt9
	 PStpzTU/SsexTduiHoqXFrO9pPc793asRdygAZqGzPaVUlNc+tVNXhayqzKnsRhJO6L57
	 OE4M0BF40uRlus2qNKEr+BjZ+vNj2HifhmDdre2utLd669cyfNSYDvP0+Cogfn8ypwugZ
	 aMafc9iH3OpLqoHWzU2ivFtPnj08gxEVstzfjP0j6Eis4iyp9df2sZyAj6m+YwSVQZ6Nc
	 ee0Mv71bPvO656HQpHktHoWwcaNnqFdwoXHT5VEV5PeKFwg7UPZ65NNXhTYtelOXrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=neys.be;
	spf=pass smtp.mailfrom=neys.be;
	dkim=pass header.d=neys.be header.i=@neys.be header.a=rsa-sha256 header.s=x header.b=KEJMEyvn;
	arc=none smtp.remote-ip=95.211.194.65
Received: from ls03.alfaservers.com (ls03.alfaservers.com [95.211.194.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8B9606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 20:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=neys.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=neys.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=neys.be header.i=@neys.be header.a=rsa-sha256 header.s=x header.b=KEJMEyvn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=neys.be;
	s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:
	To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Y8w79M8teu+/VAidzqh/TAVcwHyKNh+jKuCBBFSaSjQ=; b=KEJMEyvnast0e1sAH8ewvmBnn/
	kDs/UgpoGhFrAeira8vIrVRYCaH5XT/M1vd0JKQP9YCqHWDcGlgX4ORdtHO9FO+VMrEEkj6q7q7gU
	UssGnc3He/ryLQjR08LAGmp/L0w0GZ1m5ojecfsWVex0ztIcA1iQPXQRLrHl2GxPSGVUP2d8pUipB
	dznrTgOvIAT65omr+HstWukQstZeEhsp7nid57veoehxofVBvrlhGIM9Np1/f3KTXLkETZ26gmvLQ
	xENBIjjTDHVtyMsz6zCgWE9Ksa8Lip/1nOU0OGHxjEH3Oiefg9RFHotA1LsqIZ4I82bDL+iV/DAKO
	WVU63ZnA==;
Received: from d8d87ac8e.access.telenet.be ([141.135.172.142] helo=[10.0.0.101])
	by ls03.alfaservers.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96-58-g4e9ed49f8)
	(envelope-from <michael@neys.be>)
	id 1xidau-00BKby-1u;
	Tue, 29 Dec 2026 21:14:52 +0100
Message-ID: <a9298a39-eeea-4005-bbff-f86b1a568604@neys.be>
Date: Tue, 29 Dec 2026 21:14:52 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] HID: logitech-headset: add the PRO X3 LIGHTSPEED
To: =?UTF-8?Q?M=C3=A9ven_Car?= <meven29@gmail.com>
Cc: jikos@kernel.org, bentiss@kernel.org, lains@riseup.net,
 linux-input@vger.kernel.org
References: <20261229114620.1639470-1-meven@kde.org>
Content-Language: en-US, nl
From: Michael Neys <michael@neys.be>
In-Reply-To: <20261229114620.1639470-1-meven@kde.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: michael@neys.be

On Tue, 29 Dec 2026 at 12:46, Méven Car wrote:

 > One question, not a blocker: your capture was taken at 100%, where bytes

 > 11 and 12 are both 0x64. The G325 patch [1] reads the level from byte 12
 > instead of 11. Could you send a reply frame at a lower level, to see if
 > the two bytes differ on the PRO X3?

They do differ. At a lower level the PRO X3 replies:

   50 23 0b 00 03 10 00 06 00 05 0a 4f 50 00

Byte 11 is 0x4f (79%) and byte 12 is 0x50 (80%), so byte 11 is the
1% level and byte 12 looks rounded to 10%. Solaar reads the same 79%
from byte 11. This matches what the G325 v2 found, so the patch keeps
reading byte 11.

Thanks for the review!
Michael
