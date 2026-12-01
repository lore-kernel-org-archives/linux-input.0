Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090879;
	b=V0DA3nZMusIbiyNbV3iKtqpKbl8UjPucmHAYZlV6Yuxp5n+DF4URMhsCBR7guDQ3AbVM
	 FRi46W1RZfGH2fPzRJJ6N251U5vcn+e/3h8a17CY53DkG5JohKk3f8YZpMxWvOAXRwAkl
	 0dHF2Gl+caqQvTIX9VaEgyHjbhIZ3UlJzcSMKGE7PUx4IWZz8g4LJY2zRuHZtKZO4j0eN
	 eUvsDir2jW1G06aLHELUmVIKlGy9u1zj+PW5ZHEsHXQzTTB987T2cN8VXPFbczP1R544L
	 u430jiTGZBXBu/MYmVJg/aKGGvltg1qvp+BSm+ssCdXKssIBxsZgWqMoNXzNUB1scFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
	b=IKTM+3aR432nY5BimoIYrwKXwoobRGtCSzO7Nm93Xea0rWSyMF2bXlWR6NGSl4vaw4Qm
	 QgW/p3evxtaqkz9f8N/s3+1J0cJRswPuhL0i37EtPd7S4ytJxwcHQ3daClL3rwUOYySsA
	 dGsuzuJEzwHB5zt5D9A4xIEvlZs3YXqjGsQP2wzJyP8A78kuKUFWIiZr/K3pIe6bpxYt4
	 gtVkE2/vkQ00XRxPolaAfjJQWHXLoGpwiLaeNiW7kzXly5mDAK+KxTpzwDM6+AR0bv4jL
	 oVnQzycWCfSyAgXVgxy9r1Rsy0rOCYOss18zOSKismwTZaSY0yAZWHSQkmEiU5MNyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B12606A327
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 02:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B12606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a05b210703so5247968b3a.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 18:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090878; x=1796695678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=PkF241rkUF4i6RMAjZcZVx648SKRcbRo/YPBkv+guFaHlUctUpFZDTA/PIg+0TydwF
         3o2HkMPRlNcrcA6H4hwt3pUoR+Hjsql6th9kRipUqK6TPJNjBbFBSz8atJ6aIrse4glQ
         5PnQyZCBeeWK9XJt2LGe+YwNZfDWTaGEG/DnoucHPFPjJg4VhAc65jiRBAUUzOEGz2ki
         W1sXPzqSG+vTuPaEctxsfV7TSlmr3R35SsS6404m/OGGwRQQ6YRn8G5eNabJrNebXN22
         QpJQi/97nEMTJG/p7osYuCHepwawxt4V+m6eROkqvgWdHctd/m0mpDwVqHn39fBaeg4l
         coTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090878; x=1796695678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=A2ZVo4gbJtoiOckZJ5MU3fYLQF+lwpVGPmSeVkHzwoNkxP+85qEGA6fwhVD/DD0DWx
         vqbbGM/9lFS9bwRm22neo8Jm/7od6E4YFnGsoTeEeivS4QT2a6YuyZ2EP3LWRAcYKgGn
         k38LIRs4wrOJqBeO9KJsHvFcrOW2Gg3f3DW52n2anRJdGSDxPTfbIXj7EL+VTHlCKx9+
         gIp6yYMakodUArPPeYpbaDaiBvho6EbuVPGR5DwTbsgtXQibel1KzoQLP0TYBBHBB6Dr
         bAi6eGtiWTwK/WkamyFo3ZtBqvmmio0ociSIYucDxtKGEc7Iu3LrInWdiLOJ049gPfTL
         XUOg==
X-Forwarded-Encrypted: i=1; AL+hErH5+eEMMrCVoUs/uEG1MMJQBcIlemEj6N9EHzRc6xqOgvJTNZPZ6klyZygViEtrhoS14u/i2cCEoPCwuA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9imwWES8R1F9nSO718Wamn8k7+6hVv3KYBP28fLv0pV2Ci8JtR
	TvxaPWpXjjOkj2DzcfxaAg1Gy9+pXOEu+BFLFwMEnpkixvMGgrb3/hRZ
X-Gm-Gg: AZFdTZcUa0sfp9nTz4mFsKFuuTS9HIAT/fFyLqUxO5tFwFkYpgL8sQHhjfWQJTHZWbv
	BgIKVvJ9x+XifDiM/Gd9Gp6qHIjhrMpVXuVrNpzqJKe2t8ThDIJryh8nsTrqr9iYSyg+doiTTIL
	QbLppfmr2T8R7Lg6PJcX8AeoEdADlEVLmHDlkiLtyQ8lMDtZaNzFXOyM/VnzhYV9X5fWRynNuvo
	3EoX7PkdlgO/gpVRKV6LzAujURVmKKyKY8cBtHJl3ENfUa99BeHQmu15YbS8bUwbiIWlY7GM8Tk
	23TcVcMgwooU2l44Cb7z6M9LRaS996cvIqFQnYvaVNH9gPOd9lALT5fNMigg4fzphaERBQ31SPi
	tnatzlgoTnmjkG1jEWARLhB/QVL3E5vuScX2vVcUCf3Q0VkNTKiRftPW0IGNqscoaJDT9pDLLTq
	Zx39FgO02mzdeBjGTgJfR1O+RKBAr9LSCtzEbWR8AULEVifTY5KJwPIFukknmqtWOc6OvLbQ9/M
	T+YRSKQiPm/Kq4FfrhPOg8zdbBtOtMTqPkazMAB1aQJKv0N8kps7r8fdqgMfLc6x1w+WMx9m5K4
	iUCCyvMEoOGW+vXounMsXUGlnJq4XUTGncUtBhwYowcuoIGX73RLVDP9ZO+PyBFMRUFrSj5W/JK
	B08OpCQbL+tIZ1lNFmH8n8F+lFRqFis1HkpGs6w+woStI9eaakOpIKENQsNC/XRR7og==
X-Received: by 2002:a05:6300:404c:b0:3f8:63f6:c8cf with SMTP id adf61e73a8af0-4014c051a43mr38285838637.55.1796090878376;
        Mon, 30 Nov 2026 18:07:58 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:07:56 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] HID: sony: handle RB4 PS5 guitars that do not report a battery level
Date: Tue,  1 Dec 2026 15:07:04 +1300
Message-ID: <20261201020704.3545243-3-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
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

Rock Band 4 PS5 guitars report their battery state in byte 30 of the
input report, with the charging status in the high nibble and the
battery level, from 0 to 10, in the low nibble. A level of 0x0c means
that the guitar does not report its battery level, which is what the
CRKD Gibson SG and the RedOctane Games Gibson Kramer always send when
connected over USB. SDL handles this level the same way for PS5
controllers.

This is currently decoded as a discharging battery at 100%, as the
capacity is clamped. Report an unknown status instead whenever the
level is 0x0c. Keep the capacity at 100% so that this does not cause
low battery warnings.

Fixes: e4bdeaef0351 ("HID: sony: add battery status support for Rock Band 4 PS5 guitars")
Cc: stable@vger.kernel.org
Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    Tested with a Gibson SG (3651:8600) and a Gibson Kramer (3958:5600),
    both in PS5 mode over USB, which always report 0x0c in byte 30. Before
    this patch their batteries were reported as discharging at 100%; with
    it, they are reported as unknown at 100%.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-sony.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 50f5ad6bbeb4..7a25f5acce88 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -1159,6 +1159,16 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 	charging_status = (rd[30] >> 4) & 0x0F;
 	battery_data = rd[30] & 0x0F;
 
+	/*
+	 * A level of 0x0c means that the guitar does not report its battery
+	 * level. Keep the capacity at 100% to avoid low battery warnings.
+	 */
+	if (battery_data == 0x0c) {
+		battery_capacity = 100;
+		battery_status = POWER_SUPPLY_STATUS_UNKNOWN;
+		goto out;
+	}
+
 	switch (charging_status) {
 	case 0x0:
 		battery_capacity = min(battery_data * 10 + 5, 100);
@@ -1178,6 +1188,7 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 		break;
 	}
 
+out:
 	scoped_guard(spinlock_irqsave, &sc->lock) {
 		sc->battery_capacity = battery_capacity;
 		sc->battery_status = battery_status;
-- 
2.56.1

