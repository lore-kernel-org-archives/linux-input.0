Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311027;
	b=ZA/lin0+p7kja89xgQTtMRh0sqJ5D475qndrDkvB9wCIGOm41ITQB2cH6x1JDN43EVMu
	 olhWGZ4I5Vshlc/CcXcIVibLoIYJ5ZmBgkpWVGup3qLBqEWqRJTfqlqv6Bdvba5KO+zxk
	 lAjD9uu4fypWKmOMudQ9aQxBbqZoM8+VxnkeH9s6iEKv2oPeBoinOhX9Zm642Ja4cSX7c
	 BLeN7JRV1LmLfreQZ4KX4qRBElrB7Kx6wI+n9TXIa8p267+JWXGuv7C1Tmo3yu1snlnw6
	 +5jiOR8ykSm6kfcEyqANnhz/NhLFkndAOdu1IwzQ8ZleFdrUUTpoD4Nb12RA9TzDcgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lRZWUJ1LV55VvXG97T95GbTG1da4J2jF0cwW0FUwCzo=;
	b=d9GSfxV03tIg5OlOLeTHr932s2TusjlAMnZV5sClOwMonP5TjohR4ch19t5f8O1aL4dp
	 51qPJu+rKD5z0/Octba6c98KctCtdogLs+4EGEmq/9x3XZhL+3MFzjWtmvT08rRkiCPnU
	 V/NAuHBTTafitC0kWaOlO9iHXrhYR4LoIVL1jBrz0k/1R5d0uAi/oeZO2ASn8QylaThn6
	 ni5CkPLVyQYGRXvoavPWFWQRFbyYoMedHK91vFrmhDAS2v1jEBqvvk8ibPVF/lPvM5Wn9
	 2UoETZvSo3QdNEXbUmWcmBlrNY7wnAeT6GtVL6CESIkxWHCBQjk1qH0awSx8RKHi3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FL5yoVz7;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF16606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FL5yoVz7
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1581770a91.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 10:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311026; x=1798915826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRZWUJ1LV55VvXG97T95GbTG1da4J2jF0cwW0FUwCzo=;
        b=FL5yoVz7rQp5Hsj9x7oc97vkTXkR8+Ld85WsAWe1+Z4YikzPP17wLBBRBjdAYXzWbM
         fnG9wMHbpwedJW6JtCkjEtjjfdRm+0aa0aiV4UUtqYirgQ713ONZ82kH/17dDN1yVm9/
         /pmgT3Ag3Oigp/aZKIinIrr/9DPysPsuYNQT2ae/uXVdGh9OEfGia8ZVmm7dUl3Apmy3
         Y1hkfbtIJkzwNgC8LVWeeFxxdRjP1ghtFpLEvfCSoseyPmWPRgQ4PDbZWgQrTcdgXY1X
         DsdkGI5TZX/pCScfQJimpK45k7RP2Bf0rVjzTl+MmUSEi7nB29sLp6glMDWiZQ2H4FXF
         jLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311026; x=1798915826;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRZWUJ1LV55VvXG97T95GbTG1da4J2jF0cwW0FUwCzo=;
        b=BRjABhkVK8yWLtxk7mwaDRwKMW5dPEfyiaj4JYDZm11FAJ1HaawNippU9CGn5RYI12
         QxOErjSxAq0NJUIuVPkfD9GiiE9wP6mct0BEg6Eb8psXSooujjl9s4jznq6PEr5l9Diw
         7kGnaYYQMOIU1QCPr36yoW2Vu9JmtKgg5YrVnEvvBdMPYT+OSmnZsRJEvR3T4AD+k9CO
         PRqTQQPto8bgjtsNUTzBtutTx0XoPl3bKNnWSX4wCGN4eXboq5lo1YBnIcsSlG8s7DSQ
         p6MBUwtUig/YaeGHQ5XmFZi2cSYTJjKtPUpmEV+ONR/6p8wcJMerQSsbQ9EMIS43Uz0X
         tPdw==
X-Forwarded-Encrypted: i=1; AL+hErHKKy3yiuRUDCZtSo26rg7sP1R42/pul2c/eBGgTGJdW1xPaHBjDnIx1QLL4E+JQDDCXBD9d0MbqhEagw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKCyue38ClIOO5VSM7oopibaH8cBH7BKg6FCn/9po47FAiydKK
	diSVj0/HkTWSmihoc1envPd5sdTzCs5RQuh8LJxuZq8nHl8dWk0RauwT
X-Gm-Gg: AZFdTZdlvhD94L+9Gw1vb04cJW9kwBGZCvBRAANcM1DdBRpBgNgfnZ29KUPucwzdLLl
	OrylUEboXghBvISI+IBGTqmyhxFMC/e4DvO29hC58q6RB/qWiKgQrUXQRvjZwivP4vaIHo8d2Nb
	3rTZjkWA3c5clsn17nyzejNCP02T+EPL1rRlBAhz4IWKFut1TTdMDb8DA6sU9/gllG4/gMOORJa
	ocvGN1REO94ab7VYPffWJScc3qdrgthwG7Vzb+jaJ6uGgvjLQ3rcFpt79ORLP3v+32gCYgBHyTq
	Tk9ioDh26kmWrAxdAKyXFeXDlVeqWaz8WSuz4wD1ohhrjzQSeuKEkZS+/70C67tC0LhZa9Z+bFc
	95brmvKHvoY1jN+oYdMdex1S5d3Ye/mlx653cbMK4hI//Me3x04dB8x7AAoFbIZWpvjemNepPkd
	u60d2XDG/yOVB8lXUrskZTq4w4E2UujAkjh99/CEihI79X9CYxqPjZjuWXOn1GZ22F7LqVRl5uQ
	UE+DlJcPJeex6BChuzA/kbs7Nyl9gRr93/ibGQTedy4m4o42Y5bd3kCEyXQJ81sSXkbvh5XhQZS
	LY52flpzZSpFvEhZaofjhQCDJUW/xe32jvCiistjtdpy48NK0p85dKRYxpRwqnNW+GLtlsiAXU7
	4DxycjR/rZZwGEwoAAnR2llzZd+T3llrmfhg=
X-Received: by 2002:a17:90b:1a88:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3bbbb6beed4mr10558184a91.29.1798311026484;
        Sat, 26 Dec 2026 10:50:26 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm19370266a91.4.2026.12.26.10.50.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 10:50:26 -0800 (PST)
Message-ID: <bd60a274-0a2d-4e8c-ac56-7d9ae5fe0e0a@gmail.com>
Date: Sun, 27 Dec 2026 02:50:23 +0800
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
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
To: Christos Komis <ckkomis@gmail.com>
Cc: dmitry.torokhov@gmail.com, doublej472@gmail.com,
 johncarlo.b.austria@gmail.com, linux-input@vger.kernel.org
References: <98bdc327-68a7-4e8f-9ab4-5f838e04a398@gmail.com>
 <20261212195403.150776-1-ckkomis@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261212195403.150776-1-ckkomis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

|Hi Christos, I found a similar case in xpad where the Xbox Elite Series 
2 (045e:0b00) uses different packet formats depending on the firmware 
version. This was handled in xpad_probe() by checking bcdDevice: 
https://github.com/torvalds/linux/commit/e23c69e3324892f7420686b3aaa0403df6cf152c 
Although our case involves two different devices using the same VID/PID, 
I thought this might be a useful precedent if we decide to handle the 
protocol detection specifically for 3537:1004 |by checking
the bInterfaceProtocol value|BTW, how is v2 coming along? I would be happy to help with testing or 
pick it up if you're short on time Happy holidays! Edward|

