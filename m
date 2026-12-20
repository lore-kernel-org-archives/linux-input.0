Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759726;
	b=3STVp1YJ0MSBAifiDB+soze1DnyyF3988NOv3k26P65sNfdKE38Zu9yewWIY8p7bU5T+
	 /iPvIkhh5n7OUy+2O3S6fsmu57wHsQvJjBgJlak2CmWhXb2K+//KNzkfjmY6b7yz3oSwB
	 fk4/GUlgQbUyaybuQBgIK52cuxGfI99vZ3IxqP9PV4HAlZ15vw9YtI3JQbLJDZ0/CnAbh
	 T1b533DO1xJOeBODAQM3/WkomC45nvpYajkbDYUHsNyo+icYzLT/6gSz+AisPIPlxCXIO
	 iCreGbZrJ8vzHv0h9osqPpYyuvFqakEv0DNYK4swAp8FEg3OPNchAcpbKRSFxmXp8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759726;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag+RYDpHkIhZ0cilp/xvQOUxBwXudS7opHk10e2Ky0o=;
	b=XsKIFHQWnB1geY9m7jISAgrP14eB/OEvOW4SHIYHi2KhveeqvJw+yTpcc+mq6KNQmdVi
	 SVPWuxBdSD5rpVSbl+c8kNZW9BS9B4kuCNTJq4IzhE7ErDEAvok6kgE98SZbaHVhiN3Cq
	 jU5b/C+NYWIN/5E7lcXhjvdpVIrN69MJZAmbiyae8Z04GWVdyp69xDmb2G4AfHITYlR/7
	 C8oacLT8ukUnALrToqpdUczCDsrV7VPjTXKE2qr03zQhHzQhakD5eARMSbtT0T8U+8HmE
	 MgI1YcCSJc3ExGqtBBvQybSuCn2C9txSRr7gm4cWliR/S4VykjYOz4JiarEsVsTVQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Y7kXXLqw;
	arc=none smtp.remote-ip=93.77.172.87
Received: from forward502e.mail.yandex.net (forward502e.mail.yandex.net [93.77.172.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5B1606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 09:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Y7kXXLqw
Received: from mail-nwsmtp-smtp-production-main-30 (mail-nwsmtp-smtp-production-main-30.yp-c.yandex.net)
	by forward502e.mail.yandex.net (postfix) with ESMTPS id 15D761002C3;
	Sun, 20 Dec 2026 12:41:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-30 with ESMTPSA id ifZHlEC7WSw0-2sN5D7N8;
	Sun, 20 Dec 2026 12:41:56 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797759716; bh=Ag+RYDpHkIhZ0cilp/xvQOUxBwXudS7opHk10e2Ky0o=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=Y7kXXLqwNnUfkQXaBv7vnmgkqrpicJjFnqsOVtA2ABXLc24F6lx5ZP94H1X/PkpBu
	 bQYA4/vBkmq6v4qGsSgABfG7aeeHTB8ogn9yiOwEXEhZGGTEAmEDsZXvoN0JvLvKWP
	 saW1DKRXpyuab++qK+UYk5prWKVa3ZxEmD47Uq/k=
Authentication-Results: mail-nwsmtp-smtp-production-main-30; dkim=pass header.i=@yandex.ru
From: Rostislav Maksimenko <Maildeltachat1@yandex.ru>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add reset quirk for NEC VersaPro PC-VK22TGSCN
Date: Sun, 20 Dec 2026 12:41:44 +0300
Message-ID: <20261220094144.12570-1-Maildeltachat1@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113237.3150-1-Maildeltachat1@yandex.ru>
References: <20261201113237.3150-1-Maildeltachat1@yandex.ru>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Dmitry,

Gentle ping on this one. The data you asked for was posted in this thread on
Dec 1: the rebind test on a failing boot (both the keyboard and the touchpad
come back, so it looks like a timing race rather than a permanently wedged
controller), the i8042.debug=1 traces from a failing and from a working
i8042.reset boot, and the cold-boot statistics.

In short: the AUX probe reads a stale power-on scan code (0x69) from the
not-yet-ready EC, i8042_check_aux() gives up after a single attempt, and the
keyboard recovers on its own about 0.8 s later. So the quirk does fix it, but
the evidence points at delay/retry rather than a hard need for the 0xaa
selftest.

If you would prefer a different fix shape (for example retrying the AUX probe
instead of adding a DMI reset quirk), say the word and I will test it and send
a v2. If it is just a matter of timing around the merge window, no rush.

Thanks,
