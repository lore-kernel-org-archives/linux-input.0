Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757629;
	b=cSJUQxi98OqGp5IMQQjcX0k9ieiqlDL9ydBc/D/ZHdo2xpor7Qi+zS+2nS+PudKGSovx
	 QM8CTIpqb6lyXAmaeUhRUqkeLY0HnEyDgevovbk4ktDpAzx2EvC/Fl6ChdWb2bTuHmLCP
	 0hBf1xXx/Kp0e++/cgT3WrRI5X166RuveoTBZ4NAWV/GFaSZ6Ipm1NQjvgx8S4tauhCWs
	 xje2zCE8iW1OfGHSMyLekwrLNmbe0kXIkWjNXihhs+7In7JxxUqOwVGQnXAKOe3gOUnIL
	 2NSweLIUj5ciS0bMXtGLcFJXHS4GL7Blr1pccudXDgZC22N8NafskKK6o1mTsErq2AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757629;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FJ0gZyn2gxqBttC72hUjtPesrF8Iql3EdkeSaYkJV5Q=;
	b=tez9FPr6Xk4091vopAc6LGgBW5Mc4L//0L1Up0XwOF1FpPI1S2mG1eRfEoqsgw67rKG+
	 FwNXwb1YlPs/GXM4bKlL49uwCMqAipEY3KigN3W177UG2hktyq9LP2XOXbO75GAo2uJng
	 9q4+D7FXJXkkjTK6T6qLnHkk701+tusmiprobmQXsRL3q6op2oJlXK8VucBYt/9XjeIsg
	 QfrkG0o4UUbwp7Z31GLj7jdEFLR6PbTSzTZeZ0Bu8/64CbWysGZ/uku07tM8BI8HWUO5s
	 78n8LOYeBOVtl+1FTRpa8TmNUXNfbAUqri4p+2o9hQTj1MA10p/jz2GufP/nOvZjL4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7Wbpk++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132B6606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 09:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7Wbpk++
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757628;
	b=uFot2hFlOVOLmpMacxLLxauOaqaw/JS8cPz31JuEnBRtBlxFvzZ9FFdlREchont35sNQ
	 CmxKf/szgDdJWONorme1IXLQvdcP7bYtzHLgvuudtvm4o0jfDV0tCvi0lruBVCFnFtELK
	 sD24m+X0NE0tewksnAjOGf4rhkvi8smJc3SGnUFJ6EkYDLcamtKHmlgqzSwR5SUzfi24/
	 lU6LM3W8mTGr4gHOaDoCfAzz2OX0L01rKal3DVOdb9NqHBRXiDvbZYJ4toD/4SGOVylR/
	 m4STHYBz7xk4Mtu5uuWqD27aOWNB6+BXZ7Ustpn1A+GUrapRh54FmKAee2HbTlUbc4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757628;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FJ0gZyn2gxqBttC72hUjtPesrF8Iql3EdkeSaYkJV5Q=;
	b=QqRMmmAaFGTlntX9hI+iq8CwmeMSk/qhmH5bAjOvxe92fHo03JaWmokhMbcYgRD2GJRE
	 WZlLZiVLgPXUuvY17StqRDHCQ5maC/rkznN1+9ZtUBguYwe/pEdADlCJJ5WgrnzICGajN
	 Y5j5qosRNGCsNXRKmn8mIZEQYRaARpwbN150xVRkBQyeNuSf+5dcADi+ljVNF4g5K12td
	 bfXNiLPYVWCfav3V7Smu78Y2emBZFSvYM/E6P+4DdC1HaGh53NCv/TUvfiMJcNBkTQtgw
	 Ar678VtONRs8rN5pPEH/LjhwSqaxuX50w5CDg3+saOOoGrLwCdxi7UiZAPGFbR91iaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E65F1F000D9;
	Sun, 20 Dec 2026 09:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757628;
	bh=FJ0gZyn2gxqBttC72hUjtPesrF8Iql3EdkeSaYkJV5Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k7Wbpk++cqxlxdGPTNhsG1e2T/fXPwZDgHY4q8D+9oMY8fE6mOtQAxZiXuIt2F/h/
	 j9MCRCqxCy8cRFIMPu5LZmWXAUVCAT/6HSXVeuTx5NNRqJ8r1TVb9zPmi/PDmNOIex
	 N3IDGg7hh0AN8Zr+fGnZsDnDrzPxuQCj5PSkCfzbwvua3isZvyuhjoyNyfqDhDJC8z
	 RLfMbHirPHAQjwPi1zwGZQoh9UECARXDtlQGQhU9A8F75A4PFGnprX/+dSulthro73
	 qrq6PADYnWqvBcsCEDdjQwzdiLG4Xlbn3oXVOANhG3MfZavhsfy8molGvoS+7JSM0A
	 rcRFD2EEqz2Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0A6D55BD2;
	Sun, 20 Dec 2026 09:07:07 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 17:07:07 +0800
Subject: [PATCH] Input: hideep - check the reported key index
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
Message-Id: <20261220-hideep-key-index-v1-1-d8ffed26162b@gmail.com>
X-B4-Tracking: v=1; b=H4sIALqaJ2sC/2WMywrCMBBFf6XM2oE0ohB/RVwkk6sZhVgSlUrpv
 5vo0uW5j7NQRVFUOgwLFby06j03GDcDSfL5AtbYmKyx+9Faw0kjMPENb9YcMbPbua0zgmjEUbt
 NBWedv8rj6cf1Ga6QR/f0RfAVHIrPknr0Z+w9resH9RDGRpwAAAA=
X-Change-ID: 20261220-hideep-key-index-959390ced0c9
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757626; l=1702;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=B8idosf1MSABSEt2ak8L9wjRakGJviFkGQ3Zq5L4Rpk=;
 b=8OD5lWBAMFCRwc4exyFV2x5G21IwUrreGSvl5yq2+/UWL9X3A180xpAQrOEMwDKpnJsl0UCXK
 XyoU+aRJvZOD2uTFGRdPLpg+5wDHvcmLv726ZkLHGG8En+X3bQmATQR
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

A key index of 3 or more, from a faulty controller or a corrupted I2C
read, makes hideep_parse_and_report() read past ts->key_codes[] and take
the key code from dwz_info. If that value matches a declared key, user
space sees a key press that did not happen.

The index is the low nibble of the key byte, and key_codes[] has
HIDEEP_KEY_MAX (3) entries.

Skip key events whose index has no configured key code.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under UBSAN. Not tested on hardware.

Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/touchscreen/hideep.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/hideep.c b/drivers/input/touchscreen/hideep.c
index 9384657ece7e..adcd4cb126d1 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -741,9 +741,13 @@ static void hideep_parse_and_report(struct hideep_ts *ts)
 	key_count = min(key_count, HIDEEP_KEY_MAX);
 	for (i = 0; i < key_count; i++) {
 		u8 key_data = keys[i * 2];
+		u8 key_idx = key_data & HIDEEP_KEY_IDX_MASK;
+
+		if (key_idx >= ts->key_num)
+			continue;
 
 		input_report_key(ts->input_dev,
-				 ts->key_codes[key_data & HIDEEP_KEY_IDX_MASK],
+				 ts->key_codes[key_idx],
 				 key_data & HIDEEP_KEY_PRESSED_MASK);
 	}
 

---
base-commit: d8988f220cfd6574aeb34153ddaf561434866e4b
change-id: 20261220-hideep-key-index-959390ced0c9

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


