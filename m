Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629068;
	b=X9WhywTYo7UQp8pQrQfa6ot2Sb8B5Jl8/duIRrgfo8MdYQnkewzAEC6Csb8vtcCCJ1i1
	 TgclLq+30JyXMkRhJUYJvhDM2B4tejmtY1OrKFagVNGHlbO1d4X7krn9F30FE+JSUNySL
	 rb2QSLEpDx2di/5feDEkdjJgbl6cap33iPtg5rlY2UnFF34ty/dRUlVfnIiFOFgnhEzPF
	 84lLrEsEoLLapozQCoVTeT96WgwJYzg+iGKciUhybe2wyaFaVyP4na1PlkzEF9jMjb/7/
	 Joa5KePH6O9tYZWBy/f4JhmZwUUz1CrV0lVTca8T/etb9IiMRsFS37sNvpgxt48+Ong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r/y9ru8ljdBUAjJeZ+kMDrMoG12izBa1EXqmPs421SU=;
	b=gmQk+BdLLNosWXFSYuV3FR5/Lyr0VXGRVrLsATax2DoUwDH+27raETCauMOG9XzIqTTg
	 ZQ4m+TpXwbvFeO01SHnL3jos0dTN/HxGayegHVdKoRa/9JdjSVNw4lVr6l04znqDTZozz
	 o0Meapsh2tREVoDEgXd6vSrCUdw7Gw/XBqWhIPgL3UmeOR7tpW8u0r/ZZPBjy0svNNf8o
	 euzaZ6rKh/q43Xj8UWyZGey2f0pKyPnuEZKBa0tHn5ZDUPlUeQZi5TLrVXV2GKWsiV4BO
	 ad/btVkJ4C/pMEUSVJmTCFPt/Wx7roof6rSLtJqcH1Mb4dRhDrm88NiiPeLj816hZow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rdlm1Cpf;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216A0606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 21:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seobrien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rdlm1Cpf
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so44009056d6.3
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 13:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797629067; x=1798233867; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/y9ru8ljdBUAjJeZ+kMDrMoG12izBa1EXqmPs421SU=;
        b=Rdlm1CpfsHROKTwl63KjNifr3apkRRUlaVrYsCRAfn/yKOVz2Rilq4G872GG4r3rrH
         tk5Xmrv/6khF3dgdJ6i2YumbkhL7Eu/zJ5Y94eX/Xboq4Rvmg+f08WS97gjuTrY7Kngp
         Kiltm9Cm/GyNH7NYB32vMW+Yl+Qc9Jmt1ZHpe6VlsTTuWjw+WafrbSIZ014wqSuuHby6
         uVeulZTuwiqN9+p7Kj63n6XYg1sgOnprjZaBBEjh/QdzKmmckc6QG+DLPxQb7d9VHZO6
         Sx0sDpCKzXZxIoVTOUoTPS9YFithJXyFyVHrGX39BLOb2+73yXpbzIAiXcMew/p3KFyA
         pdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629067; x=1798233867;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/y9ru8ljdBUAjJeZ+kMDrMoG12izBa1EXqmPs421SU=;
        b=DAx5SXOWjAJjdgsztVJ1u+gcxMWW3MQaO+++Vd8728uN94QWcfMroDSoo8oYDVrrWV
         Pvpi/683l959wSQaoG0c0MK1gpk4muB0L/lG8lyrbugsJdcupISzOIQQtKQY3ZSCGYPZ
         RCv2+n4Pa6lMCScpOI0XkHNC5upcKEUvYwiwHLbntD3O0kqXA4Qz2vJwct+sfStwPD6i
         XxdYUmka97HpAk3mb4N9aaJuRVDdOOkxamMTe+pM6BC/NeV4xorVUmUtzEoriqxLLS3Q
         h33LBGSYRIXGnUx/AScKMRJdVGX5yTTtcck6s9hdXLlcUwbaGzq5gsnndspzQC4h7L2g
         L06A==
X-Forwarded-Encrypted: i=1; AL+hErGnqPonMmtbDP2pO2kRq7G0tN+HhO9Ez8JRPNZBG/WxFiHcvEApJzw646nVMT0DNkJneKXstlf7GwznxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaBPFEBvCKj6WjH9WT5B2kq8iPumPUxebD9Gs4G0gGSgR29Wo/
	REen0x75hU7UQEc4Jj5IuGe9khS7LzF4qEa04iQ+goXomRgzZTsFhrZTsnedpVi0qa63LKZLXqq
	mTs0XrkXLCiCz8A==
X-Received: from qvbiv11.prod.google.com ([2002:ad4:5ceb:0:b0:924:2cd3:93f])
 (user=seobrien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:4105:b0:924:219a:2753 with SMTP id 6a1803df08f44-9246044a6e4mr64169426d6.15.1797629066941;
 Fri, 18 Dec 2026 13:24:26 -0800 (PST)
Date: Fri, 18 Dec 2026 21:24:11 +0000
In-Reply-To: <20261218212411.2729790-1-seobrien@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218212411.2729790-1-seobrien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218212411.2729790-3-seobrien@google.com>
Subject: [PATCH 2/2] HID: haptic: restore autonomous mode on init
From: "Sean O'Brien" <seobrien@google.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Angela Czubak <aczubak@google.com>, Jonathan Denose <jdenose@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Sean O'Brien" <seobrien@google.com>
Content-Type: text/plain; charset="UTF-8"

Some haptic touchpads persist host-controlled mode across reboots. If
such a device was previously put into host-controlled mode (Auto Trigger
set to WAVEFORM_STOP), hid_haptic_feature_mapping() caches
HID_HAPTIC_ORDINAL_WAVEFORMSTOP as default_auto_trigger at probe time,
preventing switch_mode(..., HID_HAPTIC_MODE_DEVICE) from restoring
autonomous click haptics. Even without a userspace FF_HAPTIC session,
the touchpad remains stuck in host-controlled mode until Auto Trigger is
explicitly written back.

When default_auto_trigger is initialized to WAVEFORM_STOP and the device
advertises a WAVEFORM_PRESS ordinal in its Waveform List, fall back to
press_ordinal. Then call switch_mode(..., HID_HAPTIC_MODE_DEVICE) in
hid_haptic_init() so the hardware starts in autonomous mode matching the
driver's initial mode.

Fixes: ff66b8eebbab ("HID: haptic: add hid_haptic_switch_mode")
Signed-off-by: Sean O'Brien <seobrien@google.com>
---
 drivers/hid/hid-haptic.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 9497ecc8361af..4d2791a155aee 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -456,6 +456,15 @@ int hid_haptic_init(struct hid_device *hdev,
 	for (r = 0; r < haptic->auto_trigger_report->maxfield; r++)
 		parse_auto_trigger_field(haptic, haptic->auto_trigger_report->field[r]);
 
+	if (haptic->default_auto_trigger == HID_HAPTIC_ORDINAL_WAVEFORMSTOP &&
+	    haptic->press_ordinal) {
+		dev_warn(&hdev->dev,
+			 "Auto trigger initialized to WAVEFORM_STOP, falling back to WAVEFORM_PRESS (%u)\n",
+			 haptic->press_ordinal);
+		haptic->default_auto_trigger = haptic->press_ordinal;
+	}
+	switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
+
 	haptic->input_dev = dev;
 	haptic->manual_trigger_report_len =
 		hid_report_len(haptic->manual_trigger_report);
-- 
2.98.0.rc2.307.g244b56dba8-goog

