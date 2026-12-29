Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529144;
	b=SN/mfx6WFKAvjzkvYtDiIsha/LjE0xuWH6Nt0eiJ3FUP0Yd+xSWmxBngPDx8hQ4lmhsX
	 ssgA+tain6OGYSvOICYvKW90SN06g3MumHEEfPXj4u7nJwaPovlpQSk4enoGah69SOHnl
	 JHZZalJSV4teoRIvIpeCVGzyRL8erhtlFwdoJ4OoqvasuJSn45T6uYGUtJHrWsUKG9fbu
	 kHK7oj2d4RPiAPvNg0ezY2IO9k/dgxhUXaTqnpLdiN2mu9AMdzoxZMVSH7/Iyo/0KQUJy
	 9FQr2BwdSEPv5+Ifm2qTVtjzkO2Tu5EuYrxWJnN21O7wCVLUhG72QKxCt0iMUtKFZ+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+8VlI/PZ7ouTo7aHkPEz/j+2BAseAJT16l+Z/ihqWwk=;
	b=QwMPqQn+qXEPXDUY0JXZCJzCtaokWs9WN8WKfWXJabekUk6cB+cXIxGfXubm7t2yhWYN
	 qcEp+wY8z0DOduy+AdRFQGgRPsClT1/rqUCc+o/4u+mBaBrQtfC3QmbqhhxTKM77AyWLB
	 H3wxTCN1zIzdKgSJiCEj2sSba/IMUHZ2fmi9Hi3hcp5pPfXTCJceteg5khy0VaKsD/SsR
	 NEIK+wfgt0Or/Ua7JecS0IAuQ8XJEcG52IUrPOIBnybjvXrdqeybxQw+RfvRUvxXcx4LD
	 n42yPk0gZFFZi+S3epkxThRaQXKYbd8BBvypNkVyv7VZq3h+5q1YIk/7qREWYC+SMeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiB88Bn+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A5B606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 07:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiB88Bn+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798529144;
	b=D87HM+gUsrvF4p680I0eAkRa1/HN7Ric44T6zkG6x9iL1KQAlW8oW8f5Rs0A0NKFUv0y
	 xanhot02W9VoZHIs0+TtyK7hxZw3iD7eGOr1eOOuqa7P2aFfNXz3dBY8J2cqHk1globci
	 llRl2vC1iqx/pmiU1XwVlJcLY5BVVYJ8oVT2Z2lrTFk0Hy11ja8FVcbW77F/Fw4mcsSX1
	 I+0hUAX7kVthAjd3eb32IYci1dvqS3JUmOs0UFTvBcu46/aDny+MBfXnequRrDTRVIDAS
	 6nraFot2X9tv3sTvcbvsE6TDJMOEHDY0wiQL66V774rvpcs6OuWZLjLmDHEOcl1tHVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798529144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+8VlI/PZ7ouTo7aHkPEz/j+2BAseAJT16l+Z/ihqWwk=;
	b=bS2i0cjKN+hWe630jqh7VQh5aZcZW1xIzSK92r6KjlnBUAQ300MBdUWmRNTWXIqCjr5R
	 bq4sc06HnwaOG2QarxcYU/De+XoM4KQhj0i7rhNHwMT9soNcJHD9xX7ZLFgp+hDcYfBkH
	 9vOcpo8A8u08okdRDES/duzRg3HCodFvoZk5q/ALR5jZaUBD0tTkfJ/h+/G2wPkb7sSj2
	 oS+R+u3ZuSObDKYogQSYg/WjRXhVkfVu1/JTMIUF1Jx1N/OVwn+/HcrSq8XtjJW5naTNQ
	 SQvM3mo8O5HXvznEddb2UncY44c+L1e2wiX75m9tv0cR+Bf0Dt+zD14ntBA43/33V2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81CAD1F000DC;
	Tue, 29 Dec 2026 07:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529144;
	bh=+8VlI/PZ7ouTo7aHkPEz/j+2BAseAJT16l+Z/ihqWwk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CiB88Bn+CCM1QaohRNM2f6luAhL7/qG1RdxARenhASYHC4mSq9n3fpnJ8DqxwWBDW
	 oV8BfAqOVATbvyb7uWwlZQfrERnmPmQ+EpSc6Svd0dcQWRXwswx94/xAfvFtr8jJJs
	 W4M7fyueXiasNC/pDunf+NyO2K73pVovmE7yC1W+qbLQqOMY7SLhwa/oa+5r2Z49+X
	 wWQ/ob9354voUoxe2XRDimaBlwc7EX0ciARfim/8U6qRfbCIiOvw0HHoG8e6ZJYhh+
	 G4GVWed376ep0dg1O57a7WG9GVdUssfhcdQBjpVFV6gKQFCKhvSL9HvJz0twRvwuxT
	 0619xgWnpkAoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9ED05859E;
	Tue, 29 Dec 2026 07:25:42 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 15:25:42 +0800
Subject: [PATCH] Input: stmpe-keypad - ignore key data outside the keymap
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
Message-Id: <20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHVgM2sC/22MSw7CMAxEr1J5TaTUfApcpWLhpIYa1BDFBbWqe
 ncS2LIavdHMW0A5CSucqwUSv0XlGTLUmwp8T+HGRrrMgBYPNeLJ6DhENg+eI3UlBooGjw3b/c5
 uG/SQnzHxVaavtb38WF/uzn4sqrJwpGxcouD7Uv2Tlgms6wc6l775ogAAAA==
X-Change-ID: 20261229-stmpe-keypad-keymap-287e0540372c
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798529141; l=1504;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=8bezBvFkivUNHkqmIS06TuI1ZeVcvCuw06824vaGqh4=;
 b=YcJA0PlkezF1PUXfNDsR1/fjzXXg2spZU02i+6ZC6Vj1LqzSMtzV3wNo20fQzepJDyGIhNyKL
 EVgRK4CPgHuB3vRJBVlYglBOQ/VgM3RGHTI+782T/O9aOOW1fXco2iI
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

If the keypad controller reports a key in row 8 or higher, the
interrupt handler reads past the end of keypad->keymap[]. The value
read there can show up as a key event that did not happen. A faulty
chip or a corrupted bus read can give such a row.

The handler skips only row 15 (no key). Rows 8 to 14 give scan codes
64 to 119, and the keymap has 64 entries.

Skip key data whose scan code is outside the keymap.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index c295caeecfe0..353aed923a6d 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -184,6 +184,9 @@ static irqreturn_t stmpe_keypad_irq(int irq, void *dev)
 			== STMPE_KPC_DATA_NOKEY_MASK)
 			continue;
 
+		if (code >= STMPE_KEYPAD_KEYMAP_MAX_SIZE)
+			continue;
+
 		input_event(input, EV_MSC, MSC_SCAN, code);
 		input_report_key(input, keypad->keymap[code], !up);
 		input_sync(input);

---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261229-stmpe-keypad-keymap-287e0540372c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


