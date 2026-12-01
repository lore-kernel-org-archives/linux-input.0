Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107459;
	b=p+erku9lmDJfWsUdxmOvUEatd4qjWtWED1T7xCuuVAV/iWGitQAu37h76pWeDqwuNNVZ
	 DedGoSt89Xf9Jof4bvbq/vAsxzh6K+qImKMFeUecxIXfBE2UhWc4G09g6JWueabrTPB8D
	 P7R6V7IfLLNcY7u1dA+aSLjrdaagYRBQkhKU3WN3QGFEc9G2MYrzfaKoPFeVlmwa/JMS/
	 vOXkrF9tPJ8tagMt4GSGxrVUCUVXrfN/Kfz1G+oNqKm0AmBW++/hMoDCg+tNiEK1tWFi7
	 8vcOeVUL685h5MkE4DsF20HoV630dXpUZf026HLE2xlSBNblR+8T2f8dZxOaJTYGoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=zusqfYKWiMCgId4wrJHpUo1dC3hCpXiMgh9FArzUsyo=;
	b=SluMauPYcKB61AN1n1Aw/aCxOSlKU/PUm5bA+G30+fsSWnJIkl8a0wsa69QimPPp0BN5
	 B7FdsdOqBh6mIBFHRbjB/w6l8SJlYcTiUhhLgB8wi36MmKVwv5OpAyi2tQatExtpzQdyV
	 n4eA+AbX4kWW9PjQynewEMkI8yKC6NYSfpuB8aLb8QmqAC7/dvAPJvtwPnR/U7ebFmx9l
	 XxKgqtqf0QaPBi07YiHio5905ycvUwvMyGRRhci6lDb7JcjawNMYpjT0oDM9dwJvlhmIb
	 +5ZW7LcB0jSuyJJju9MN2Tj8xLcxGTizKG8xj41ZIa6oSFotLeya1xzmgFGIJZcUh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bobjdQzD;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B38606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 06:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bobjdQzD
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so17084846eec.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107458; x=1796712258; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zusqfYKWiMCgId4wrJHpUo1dC3hCpXiMgh9FArzUsyo=;
        b=bobjdQzDGQ6wo7ZhiqZt2NiJT+PVTHEXb6ubxrsHRbeuIbrzgD++Jh0hcsQhdbyTsa
         lKvjwryqQuNNJJklEP9ULlx0/vsbDyr7sIXpeGqMucczvE6ezRMMZv8TczBVwNFV+TI9
         CCBx2QdyS+/p+f159caXctbkuHoiZV4ZetL3LfQWqLKHb+dpbk9gjN8qfaNjDoDOdIZK
         K6zPcKszZ1mQCa2fp1Djs3OhbF3hzzSGM22KQHkCbrQkdJGb0/NLvUU/lczwZxUZGn9L
         woqENmO6qPOG/gV2ZszlH7ZQKWd2UzWermV4lu2NYGwxhFRkQQOGcMT6Wb3hiiM2eixv
         IRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107458; x=1796712258;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zusqfYKWiMCgId4wrJHpUo1dC3hCpXiMgh9FArzUsyo=;
        b=WBuxZDTDorP8hm7GDeUHzagu4Czsvo+7v3HKpYLjlkoKIkWfeNyjoMX6DUx4M94KW+
         Vl6W8HF2rUWzSK/4qqmicl3Sy0aGRpS8g4b1K4AbqCwXQSBig/WK0NF9hLP3LtPmoIvZ
         d9olUOhFK0b/hCT7Oh0/UJ8RLWagrMaTs5crb/ptE2s6imWWtVbqGaojBLTs/fpqpIcu
         toeDFsuClWb2MvkFS6oBAdtMOxMy541Rtw2BpJnY4aljhbs5Y3k0pIaGsW9HmT9shq/n
         90H0iUrhnEbQuousOabnfDw5ni0hGjmLU4aPk/uVWGL2M3PndncCqr4SGyTqMRermB/Q
         Wsuw==
X-Gm-Message-State: APuU4Z/0cJWht7DFDa8PglMHcQtsGkcSuxFuyittxuNP7mPIekverrVq
	lXTRRZKFDDmk3wwaIFljqZgcSD8RFX3y2Dh9qZTnsJMGWiiDzUMLo4un
X-Gm-Gg: AZFdTZe35uR2xZCNpTfISFe3x8+6MgIZKvQC7/Xj6rZGDfuwRvLqvPGD+aGEGZXCu8Y
	U4JUQbI/904hhQgnpab4Bv46seGKjomDNwxryVMLQ1P1EbgpkJwRFrsnel/7UFKWsn7QXzGzZnD
	P3VI1LsGfrwZ5l5PEmTzrVyYBJjqZkiUNCua0vDAZOkaB/AFPKJ8wFV5hfoKHW17aj5ZawD3NMY
	APwIfSt+jA7ZR0Mhcir9aJcFx9KsklVKbGA48H9L437ssPoa82urR1pb5QgvGgmaFRHPBR3vp9W
	u0DOGjwQBTTrXO6FGnvvO9a6615jH7btZvd8H0bTEqtHUUbnTZPVYnpQqGBa1UoAc5RGh4BFlWf
	6SWkywfjUPkr1eyXGQuE3EDmXJrUzBIGBs1XEHO/Smz4tlnctTS2WAD5l8ZDz1FiBifMkoylSS/
	QFrNa4akw5b2SwEx1fZZgFlxPYUKbu2yETpflCWpE8JVugChg1mbceaAXbG+A1yVWhuxmIJztkw
	I89Yy1qM3Ak1yeNXoz+3ne24p0DgWDklX40RP9GHORzKGY/vyYy1AJbB5phyaF5KqRUUEL/pC0b
	Rbf5W2PO5k+aI/ubXQ8PrnhDaoeHrDAPqwrP7oOQsBQqR72h3iAVvWWBG6GVCrALIrfo
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr19029396eec.12.1796107458309;
        Mon, 30 Nov 2026 22:44:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm66631441eec.17.2026.11.30.22.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:17 -0800 (PST)
Date: Mon, 30 Nov 2026 22:44:16 -0800
Message-ID: <cf414aed6b5dcd0e6f3edecde47f195c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Rostislav Maksimenko <Maildeltachat1@yandex.ru>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add reset quirk for NEC VersaPro PC-VK22TGSCN
In-Reply-To: <20261128110810.3347-1-Maildeltachat1@yandex.ru>
References: <20261128110810.3347-1-Maildeltachat1@yandex.ru>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Rostislav,

On Sat, Nov 28, 2026 at 02:08:10PM +0300, Rostislav Maksimenko wrote:
> On the NEC VersaPro PC-VK22TGSCN the internal keyboard and the Elantech
> touchpad intermittently fail to work at boot. atkbd reports:
>
>   atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
>   atkbd serio0: Failed to enable keyboard on isa0060/serio0
>
> and the AUX port is never registered, so the touchpad does not appear at
> all. Both devices work in BIOS and in GRUB, and i8042 status reads are
> fine (no "Can't read CTR" / "Reset failed"), so the EC-emulated PS/2
> interface simply does not accept commands until it is reset.
>
> The failure is frequent: 22 of the last 47 boots in my journal show it,
> and in all 22 the AUX port is missing as well. Rebooting usually fixes
> it, which matches the EC not being ready when i8042 initializes.
>
> Booting with "i8042.reset" fixes both devices: the last 13 boots with
> that parameter show no failure and a working AUX port, with no side
> effects observed. Add a DMI quirk for the model I can test. Other
> VersaPro models from the same era likely need the same quirk, but I have
> no unit to confirm that.

Before applying this quirk, could you help check whether the EC actually
needs the controller selftest reset command (0xaa), or whether
"i8042.reset" just delays initialization enough to avoid a boot race
(for example with the EC finishing initialization or concurrent async
ACPI EC traffic such as the battery driver)?

Note that "i8042.probe_defer" would not distinguish the two here because
it only defers when reading CTR fails. Instead, if you have an external
keyboard or SSH access on a failed boot (without "i8042.reset"), could
you test whether simply rebinding i8042 later recovers both devices:

	echo i8042 > /sys/bus/platform/drivers/i8042/unbind
	echo i8042 > /sys/bus/platform/drivers/i8042/bind

Under the default reset mode, unbinding does not issue the controller
selftest, so if rebinding works that points to a timing issue rather
than a permanently wedged controller.

Could you also share dmesg with "i8042.debug=1" from both a failing boot
and a working "i8042.reset" boot (including the "PNP: PS/2 Controller"
line)? That will show where i8042_check_aux() fails and whether
i8042_controller_selftest() succeeds right away or has to retry.

Thanks.

-- 
Dmitry
