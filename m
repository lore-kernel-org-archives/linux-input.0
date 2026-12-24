Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132581;
	b=Jd25/P7a6iUI16UxZfR63XL79TWxl7xwN/V5MhFOs8sC2HmDYiBk1kgAWQ8t/6lGwznd
	 vaNSWzyVhyMocrcAL1Vv7s7ouReJvMgoSM50KhZv3sOGIPj581sGEsC4HmB6AmzzQe9Mo
	 MEGQD9r6hd+0YjU4Hz7Ug2B6E4Lz4IsIEP3/wWf4w6yto91w2TL9ydCDtkerqQ5ai8N3q
	 uTvPMYBKpDPiDqOjrdKR6gbR0L49M8G2CBnBqROZibCh9LuxSEwIjcX4K07FzZXxMGs8p
	 PCvlj7blHtV/CCCrldzjXxEPMGp0QzpBhXVOKAA92rs8we7sP52HQkE74Fq05bXt/eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yh5QW4VpfdZ0tjXB2FYD4xPk2PGaLP2Ayv2+zM2KefQ=;
	b=5jJimp8wAhbf0AaB5OwWmAXtkCYV6Uk82JX8AKpt4Gv9An+6cbyk6hCrvaECdnNjPBRI
	 1qFPRANMXmZ87r9AOef1h8lsydEaSRT5Zc00T0n39RyprjTsf67SdPDk0yC9iX1TddMm6
	 605sk4nJq0Bl6RnyI94hGsbKfiXTJ8KYwpDuw45dbbRb/s4ygW22Atn1dJAVLEDM2eygn
	 liUojx+a45VtiOgs+2soaM2L/WNDuUc1kP1NEsDDCk4j9BXsxvQfhmosdsZjNtF76e537
	 hLVL4C75OMM3SU7Vcbcvm960wEosvewn2X5kzNDWTZ9y8clAuOaWYdVEyS1lFnaHJnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NFg/nYIh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360D4606A68B;
	Thu, 24 Dec 2026 17:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFg/nYIh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798132580;
	b=cs/g3AtKwzi2q58FGt1tis9Xs53FQzKgKUpBebwB5Wmfe5dXvMRyYSlxfvpM7db/htk9
	 c4+7SuHrOZoF+4Oja+VI/iagkn3F05JIzOxRi1Yn9DlHGinNIMG4HcCbzPatAJ6Fe3s+0
	 5U9ORgoZCtYkuZ74mowBbqSFao+gFeJFWI3958z4RG8XWCijKmyDXJcIgZlmZrL69k2L6
	 gz2NyzvXLPH1HyEj8QjQogJN+qbb/CgaZmlrEbWrnfEGmBl9uvGFaQuPDQuXc5uaoWUoq
	 r2+9TnYANvK8qwFh/bT5Bbzyb1ybJy/6JPGzQjauhrmO/B9ILvmkapijg+lKyyR7qRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132580;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yh5QW4VpfdZ0tjXB2FYD4xPk2PGaLP2Ayv2+zM2KefQ=;
	b=vYEsq6gmcTBG1M5wJJcfTdAb0lqfkpqSQsk02sbfVmuhf144qF51mP7qBsBNzgp47u+w
	 7eVF6SvqOmLmHaqm6F6f0Fe3Db9GlL1IoGafTSSLFfRoSlFCe46CQU3gmNoL9oqXJHXQx
	 tmNmzy942+wiwYZXidRR/lKMMyQsB6z9X9+zupBPOrgEWvp1VmrYSKv/qCe20Q4XlJZ29
	 yr92/yxB8QuJFiuR7v4vIgk4+UnlFgnwrqfK/7Cofenlo9qya2g0+CvRj+DVAKGUNbdKO
	 pOjeQStDPIcRKE+cliaIJXXqs2y9sBA8q7NhfZxKFYyEBV9cYJ8Niot6pOs1PYoUgsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6E881F000DA;
	Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132580;
	bh=Yh5QW4VpfdZ0tjXB2FYD4xPk2PGaLP2Ayv2+zM2KefQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NFg/nYIhWad4lscCW5PrG5+HV2ldQr9cIX9OIaiErIBOnmxSQVdhmSIUyNFiIWs3P
	 AdaSukut80dUO/e8sCTvYhpjZWCUHAkSbDvFR/Mgi+4gcAm3LkUgZEvgujxcdkdiUF
	 Glmo9teULDBozuay7Aapjq8ueaT48gfmfIbeHoEiTWCSt77llHEkqvlsJBJTeiOKZX
	 jcwUYVe9nBcfTANGG4oo76aIPqcRnlPhwuyiihWLFQdMfftpUV4wGqDPHuKVqxl0QV
	 pSYmADvkPLaq5oLAIDdYcV/mqXvocPGc4mSbtLKOX7QIceDAkCa9lQMBckdas+tqGI
	 ByKLa+RcLhm6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B1DA5761B;
	Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 18:16:15 +0100
Subject: [PATCH v2 1/5] Input: s6sy761 - apply the touchscreen inversion
 and swap properties
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-b4-s6sy761-fts1ba90a-v2-1-f6aa24a08f4d@dxdmail.cc>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
In-Reply-To: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, 
 Lukas Timmermann <foss@timmermann.space>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798132576; l=1311;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=hVipEfWTAIdDhznGAMsDXU4hf9VxSaNDnPpHNd7++CM=;
 b=ZdZzPy5BXa0CyhMjVnwVYVhqt6/sWBOzIlAJbnCUat6RR+XWj9twr0O2wTAum1t5Z3P67e99L
 R0snmbtJchvCNKP1v8oHgXmj/7Frt2zQtWyn69MbKdZ8xvR/WLIU0dm
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The driver parses the touchscreen properties, which swaps the axis
ranges for touchscreen-swapped-x-y, but reports the raw coordinates, so
inverted and swapped axes do not work. Report them through
touchscreen_report_pos(). No in-tree device tree sets these properties
for this driver.

Fixes: 0145a7141e59 ("Input: add support for the Samsung S6SY761 touchscreen")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 drivers/input/touchscreen/s6sy761.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscreen/s6sy761.c
index c6cc5cba577a..650c8fd76529 100644
--- a/drivers/input/touchscreen/s6sy761.c
+++ b/drivers/input/touchscreen/s6sy761.c
@@ -153,8 +153,7 @@ static void s6sy761_report_coordinates(struct s6sy761_data *sdata,
 	input_mt_slot(sdata->input, tid);
 
 	input_mt_report_slot_state(sdata->input, MT_TOOL_FINGER, true);
-	input_report_abs(sdata->input, ABS_MT_POSITION_X, x);
-	input_report_abs(sdata->input, ABS_MT_POSITION_Y, y);
+	touchscreen_report_pos(sdata->input, &sdata->prop, x, y, true);
 	input_report_abs(sdata->input, ABS_MT_TOUCH_MAJOR, major);
 	input_report_abs(sdata->input, ABS_MT_TOUCH_MINOR, minor);
 	input_report_abs(sdata->input, ABS_MT_PRESSURE, z);

-- 
2.56.1


