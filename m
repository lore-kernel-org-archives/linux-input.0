Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957976;
	b=JOpf5WJ0SW/reyn1i3kqf5icIxaZYhYKtCD+4owjLCyPZo1UlUM+fwEdPs1t+tAA1/rU
	 sjinsvrLpW4ysByfHA9faMIJ8cyxHZMHlHpK9qdDM2XZx9ejOmQmvkceXPlKcjUC3L+qk
	 S8cz08JGMzE2h2wLZjxF5NUkMIJ++MfhpIGd64pY08GQl90wFZMKd/uYtuqQcWZyhMM3t
	 2t9pylDwuOvHtWWXmYTxyQ+KqEQJkXoorW5Rot31Qm1e6XW7e/rS4qjOMDZVkgHtoMyXO
	 YKpAhGv+V9kURN993IWMsbhl7P/zIVlGuiI5O2Gq/faxcOOU/KmFWxJf936n70byr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
	b=T4sshFm8ie/zQiHs8dxI6+Oj7xUWYphJrwKn04HhrNPN41MH03a1sgBuLg1yx0FmQOZo
	 7zobmF1G6qICBOED7AqPtDUUeDm+nOiytfJdaNdLNxfNadzRxHVGfcHK0ukHWkyNB0hua
	 lq7+5ChTBdRmLJKxAfvJpIEwvJRoGCbXc4dyfOAO+uf8eglorcTSW6rFEo3aEjzAcxbWz
	 A3uJHNmK0/uer2u/F1wz4PVaSRqZ1seGQ9vIQV85SaLG5r2uGbDYlxD68b0XUCPpBZMQj
	 EpJQG65fC4N1fKXYw6p2IsBjXqRpTCWfoV4qs0Mdhb37qduz5I1wvrOFI5IULKGkXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Lm4bcz;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA24F606A693
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA24F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Lm4bcz
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526b7c6d42so4259366b.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957974; x=1797562774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
        b=r2Lm4bczC9SFLRGl5OqZ9s2bzFz1RBlQU+jHnFazQkYCV7OlfxvXL+Wt0KK8FHiaX4
         gjLPr7WRQhsCdGKmaZijTmyzOpat/N22qaysW/K4xrAeArtc0SEG9c0meHcRN4/SaJiC
         VzTppFd8TzGk2lNO+bbrWfnuktnq8G1uVGm/iK61QO2zvmAstoYHnGnTksfmkGsCKJ0r
         MDjZz0wM94fswE0zPezLpxm8xHlbZKsI249V97uDENHNuk9pvNQ75HKVcuUqG3Y234s8
         x1cCAy/gXUjwyW0l4N1U0U1h1oJfg3+aQ9RUNkVtp3/FViuyiKG6mqvoI000xzIjIkrn
         uc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957974; x=1797562774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lp3XDohPZzD93zIwpZiH719HuSwqjlrsqBfkDe9ciOA=;
        b=ah/AFwPrZX3W4x0kVjRkJXAf02VuZ2C/5jq809DyV51KmseVP59yZ2zOuOoe1/S3jl
         /3g8BAWm2UcVkIlCE1/Hh8MVFTQGRzYuV7RaD9Up6RNveKdsfDAs0oytF6dxf0347NeX
         JbsiZER5vHYsr9sd5JxXKVc/EIlVrTl8byEGEUrkExKj5//a2n6ugLuY7GPM2ZG8bh2P
         O33fMN0JJMWI0J2MFpJkrPVGsuEWPEyzRn5u7EO2pRbjqDZvkzzGmxrxlJ8eobtxbo40
         CfE1Hfvj5B8mbaSZROPVwGd9ztdDS+JkE+WRR8LoxXMXXOIzRaatUFQUEPuD6KGdCHTD
         67sQ==
X-Forwarded-Encrypted: i=1; AL+hErHKiF0yU8qJQQFSwHuNHD5AsRAUdX156T+kcxo7Bcj2wAPW8AD6Qr+FGnE5FES6W96uh6sTS1ahjCN1RQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zt9tWWE6n0dvO/OTCtW42j3COxF/eyxVcmIgJrb9iZYVvoFBU
	ABVUwysAmyY8TfXcFCpmdTWDIeuTmWQg/juILOHAzLUUChFNk5v92oG7
X-Gm-Gg: AZFdTZf5AiCNEeDHXBdPXesxEhgGq45swO3woHh8QgPskBpI42LvufFSNU1eVnuPXbJ
	FlpuEHfjFvi0R2J9LTwJQIiOsxXm6Ryq6jDO5dDycqklGvRaJLeiPcpuuimjrlxJ3V5kdE/MjBd
	koddm4QTdRPOcA2UboweFRblD5QoGHajvRNznI46V7SzJcIOuYh2csxBeOkwKexpCnizqB8S5OV
	HJRipp1+nhVmpTYFn+oU6FuarUo+hupPnOug8VJmkkjwYHN6UwXVilzPYRtGK0voCuhrYf8nFDM
	MkraXQsqANIHPPnYWEmLvJEaFM193tT70hhIEBY663uGbqNn7jvCRPgdfm+HGhBV1NPyaPBZvz4
	9C3snI8QEWTFO5I28+do16P+yjIvfLvI5tZODjBQ/+V77S+i0dZoTR0zeRT0zgrMPswnuzrbRTJ
	Bjr6SOuh5TOfH6kp/HUbEsRzVkz/sdGzjFPtgte9ruCwoYwa5QS6+MMQHfWfDKpp2IOcL6D+pzX
	SUVNx5N6Tg8lQ6g1zZTJhQ8Zk2jtuUXhNKwveEZBUVzChZtpJCeS59y+eB1N7jWMp9yuWr4YfV8
	pizVWBkArsURick1lsLKM6M5pmODKohHp9OBNCB9g8Nhr9XBndW+uTT73i7LD9vn4txeJotG/9A
	9O5RuUfM=
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79489166b.1.1796957974103;
        Thu, 10 Dec 2026 18:59:34 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:33 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 08/44] HID: universal-pidff: Completely remove fuzz/flat
Date: Fri, 11 Dec 2026 03:58:41 +0100
Message-ID: <20261211025917.2662277-9-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sim racing/flight hardware is usually accurate enough for "jitter" to be
actual, important data. Fuzz (jitter) and flat (deadzone) are better
handled by games/configuration software.

We encountered hardware where
any fuzz added by the kernel stopped axis from reporting 0 and thus
a game was not allowing certain operations that require completely
letting off throttle/brake/handbrake.

Closes: https://github.com/JacKeTUs/universal-pidff/issues/130
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index 6ecd1c18ad8b..e77e72ca4d67 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -119,29 +119,20 @@ static int universal_pidff_probe(struct hid_device *hdev,
 static int universal_pidff_input_configured(struct hid_device *hdev,
 					    struct hid_input *hidinput)
 {
-	int axis;
 	struct input_dev *input = hidinput->input;
 
 	if (!input->absinfo)
 		return 0;
 
-	/* Decrease fuzz and deadzone on available axes */
-	for (axis = ABS_X; axis <= ABS_BRAKE; axis++) {
+	/* Remove fuzz and deadzone from available axes */
+	for (int axis = ABS_X; axis <= ABS_BRAKE; axis++) {
 		if (!test_bit(axis, input->absbit))
 			continue;
 
 		input_set_abs_params(input, axis, input->absinfo[axis].minimum,
-				     input->absinfo[axis].maximum,
-				     axis == ABS_X ? 0 : 8, 0);
+				     input->absinfo[axis].maximum, 0, 0);
 	}
 
-	/* Remove fuzz and deadzone from the second joystick axis */
-	if (hdev->vendor == USB_VENDOR_ID_FFBEAST &&
-	    hdev->product == USB_DEVICE_ID_FFBEAST_JOYSTICK)
-		input_set_abs_params(input, ABS_Y,
-				     input->absinfo[ABS_Y].minimum,
-				     input->absinfo[ABS_Y].maximum, 0, 0);
-
 	return 0;
 }
 
-- 
2.56.1

