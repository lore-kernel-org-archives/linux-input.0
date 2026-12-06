Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551432;
	b=sAKfIxid+VDeWb9Ba9I/Dr7RlH/XBznQ/4xRsmyx3TJugr2VrneTMXQ6wN5IRawL+B2s
	 WCB4krKWnWeMc4oR/hz3fjcOlLjTc8qVyGFS8KuihFqr7VG98+VwsCXGqlXZ7Cbe5U1yg
	 oKe3TLpJWGD2p4VUtijl6pIZ3s8BCfYh2k1sMwqSexG5CdbxrpKlMD9Y3X3uWVH6k1m/z
	 cPG2GPJxunnlNwo+OYzVbhTrksDBXlFxagl7ZZTLG0HNe3RLWKIEZWyaNw5sSgXmb5I8a
	 j8F4qU/yCjbhHVdJ0dKlVZ616zVEfqbfcFmOYbvAiGOIt+EmD5Lej2g4yXUn77gSq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
	b=5Y1SaxJIWNgPuIergBkKjlDbSBZ12JD02vEXCku7+vCiHx1HSZnacIjIacsOFStWR/qg
	 g0F+K77wN3hAGI9H5hQkmi1elLwDhceBSAZKGGycvbLJN9GaPiLARlpDlNsUStw8dwczl
	 746+Ea57vd9nXCW1wfW5+D1diGw1tDniDjnsxBsMhV6xJiNAQWNeptrjYZi0IJHEjYeEX
	 bbwgYJSTVxRq4sQdDWtKPDe5xbAMbHl038tVayVsKhMxGUuH9EUr2HDL2yqOfM79Ej8UG
	 QeE4F7zaUEAnM5TxFox+ENP7ut0CQe7NUzNYSPW3SHVngTw8jA2IZX23MWr8+Mv/Qmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TauuMRho;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4162606A321
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 10:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4162606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TauuMRho
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so20343781fa.1
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 02:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551430; x=1797156230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
        b=TauuMRhonyxCr7FEGMkfH/pmWveubh0FD6DkjGkYeZG8csLyiEllGWIiI4dKVY4Cce
         C7XY2cS4+WBE/WuwDevp3FicD8nHiBHoQGTAHfzn30a/N4mn1uqQdUZFmjvSXM9Yf4Ue
         Pr3P543MlDjd5ZfPxUvVoe4K1HBqL5yrLRz4GwAVxiT4bEWCLVNeQ/3gP+8DcqEq78nc
         snnD5B0UMzZMIl2oTF1KaNIfOSwgv3o6Q5ChYKLrEwao6B7ZeDE1+2ayLEcgrUl5EnCZ
         eKbLgDnSy+rxyZRLKo5gOqgIgBmlps3/nuVbiNj9ysTkcPVH2iNt8EMfRnrhivVFTmkR
         yFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551430; x=1797156230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
        b=mGhWvXhVHgTOnPxiqPKLAdm1ny38HJcwUQrUQ+j6OHMBVQOUTDMKy2PRsthxncReRj
         s56jmdje3OVkpIO9SCYSXhiLzr231o5LZbonzfkM2CANM3tQlF+PR6dPevdOwX3wc+Vg
         9TNbPc2q/xnXUv3LOiU70LYjevd5EIwFPMLpNTmtEY0dZzyA3FXYQfOTcV94Xepm9jvc
         W6ENWQ498+mlGAU7J0XBD/fy6KP5TI0zvMNt1/SeUmK2OILGD7OIeSMEsuSh31T/MTPJ
         Mnp3q3VG7aopzUkpBaYOTu7sTar961CUD9Fh1tGdwnRvjeE596NqePIVe6EfoNqiFnrR
         3EqA==
X-Gm-Message-State: AB4q+uH105valiLfGGqlcJieS4GfUEWyRSY88PUCmx9pbRjnjHHQix8g
	vCcNa0Xrd0GhieLXKVAMogFK9ehIYLKRIqfLO639ibep4Qyb0K8owz8i
X-Gm-Gg: AZFdTZfH4n0VGVL2oP4bIKaAm5cMfU2c1IAekwcsvX3zOiVCZEv3lf5NKj9YoBfdeeg
	0ffA3PDwQFpSGkx5dyEY7cHx/NftbZdnsj9kHTvu+Betwz8gVeAx/HqrR+59er6hhUUnbZuZn1v
	Wx8/Fds+seiwEtoY658EM1eGuhsK42yVchZ2i1SXHW8wdrb9vFMsxttryhUWjFHX8vzDT3KWjNQ
	nVrVgyuwRvUC69n6BzZJ4igTRNhGxAk609LVgfLC7HAn4l0uVILbxwE6R2idf1XNh5HmUnEqjxS
	Ft5nsZnXNHA6HJ81SBhUKTnO4+3sl5om670GaowpXAwcH6y4doOPUYm5vahSpmADk6781YrPs11
	9Gf7XkfqZEdZpWHVAMMTe9Oo+IcWl2HgN+umiN57Ukpms+1ALBda6AZS5JVZfrVLS4dtvO0wUmv
	78EIK1JOY4b4YK+n9qLJBeuzRufEF23k0k2P8ucbeFm9RKfeElGzvVHMxhRwTd2K2jiiMNv8Udq
	ws5N5tDwyIFd+h8YKClAlrmeHPtXCWzfIYA4E1gSeIMb0DcsDoZpcxmGvpYfoZzo0b+VZOqpamD
	tAXqx4t9ooFtF9pAgLP+Yi1DLPdDWVpitBUaLqrFU3y/PIPrC8vAABcjvoeWhE5y8Q2odLiVMgo
	u5Jz+AZeD/XjlZfQYhhkzU7LvltoXiUU7L1TCKhscPyo5XDpDCvGACh/9rul1rqYWacWQqF9Ie6
	l77IiZgP2lv572bj8Gkq+PLiwa5n0bJ14UL1Ml54O61EN1stujh0BEqySxirEC8E+mzfkefSzh8
	xrIXFpq00nC54igQ2mrVwtGckxGV/eIEVat1Q==
X-Received: by 2002:ac2:5696:0:b0:5c3:3ed7:b7f6 with SMTP id 2adb3069b0e04-5c3861e46d4mr1858839e87.39.1796551429526;
        Sun, 06 Dec 2026 02:03:49 -0800 (PST)
Received: from 77a38ea603f2.centaur-major.ts.net (212-90-93-49.bb.dnainternet.fi. [212.90.93.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037def15sm26201791fa.37.2026.12.06.02.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:49 -0800 (PST)
From: Matti Paksula <matti.paksula@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: multitouch: handle empty feature report response in mt_get_feature()
Date: Sun,  6 Dec 2026 10:03:47 +0000
Message-ID: <20261206100347.6-1-matti.paksula@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When a transport returns 0 bytes for a GET_REPORT feature request (for
example, i2c_hid_get_report() returns 0 on an empty response where
ret_count <= sizeof(__le16)), hid_hw_raw_request() succeeds without
writing any bytes into the zero-initialized buffer allocated by
hid_alloc_report_buf().

mt_get_feature() only checked for ret < 0, so ret == 0 fell through into
the report ID validation check and compared report->id against the
unwritten buf[0] (0), producing a spurious error:

  hid-multitouch 0018:2C2F:0035.0002: Returned feature report did not match the request

This reproduces on every boot on a Lenovo ThinkPad X1 Carbon Gen 14 with
a Sensel haptic touchpad (SNSL0035:00, 2C2F:0035), where fetching the
Win8 certification blob (feature report ID 7, usage 0xff0000c5) returns
0 bytes. For an unnumbered report (report->id == 0), falling through on
ret == 0 would also feed an unwritten zeroed buffer to
hid_report_raw_event().

Skip the report ID check and raw event dispatch when ret == 0.

Link: https://lore.kernel.org/r/CABE=HBmmH_88d7CVhehXUV-DCCNM=Fepqw_s7i67xtA_AVFm8w@mail.gmail.com
Fixes: e716edafedad ("HID: multitouch: Check to ensure report responses match the request")
Cc: stable@vger.kernel.org
Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
---
 drivers/hid/hid-multitouch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index f63d6f655..a2af2dc2d 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -540,6 +540,8 @@ static void mt_get_feature(struct hid_device *hdev, struct hid_report *report)
 	if (ret < 0) {
 		dev_warn(&hdev->dev, "failed to fetch feature %d\n",
 			 report->id);
+	} else if (ret == 0) {
+		hid_dbg(hdev, "empty feature report %d\n", report->id);
 	} else {
 		/*
 		 * The report ID in the request and the response should match.
-- 
2.56.1

