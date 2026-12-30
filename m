Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645664;
	b=mPU2K1k9bCN+5QeOiQaiKyaeTwhXvLBvnfJgJd6EK2NnzrpauZiqcCj1AtqFpoCvKpU1
	 Iog6Nwqe3Uf1vH64cYABJihcGvvNhTmyb7CgnkJsID2QFrycrgZzn3fL0dJPK1EjE+TOK
	 1WWYTf5j1iUWojTWqGYJ7d9sxZgBsHCkGN6OS2P2pbMNn8wi/JTlSA3M4eaowPfhUoa65
	 ej161YEPcnM9TPaR8fkaXYLV+9MWJ9/WS03k05RUtOa1yqzcJJcED2LgtlFQuYmztdSyD
	 KzikFv+i8PMEjeJB7EFqOMHWH7WvNVqdFDXQc73LDY/8w7OkiH1e1Yv77FdAdkEF9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645664;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=Y+tkY1hQarcVqBim4yizCCH1ezceuePfVh7G7uC6J6Q=;
	b=lu68+xptYoYz0qClVEL+V/mU5Bp942piY6n3/wCKlXtYNo7sM90WA4w3Yv7U+3WR+WFq
	 +q/ERpwG01xGjzh2gd+pCnhLoh948a8UTqBUTocO+cemedXMM22MvEnF+Ypth+CU44xNn
	 5y+FiVMdGQ+vToe4Y9Bf7nI9XvwRy6WdMG7MzwQ+NP4LwUI6eS2ZrqZ69sB7of0Go1RBm
	 sC8cF4NL0bhSxb1RMcW41vfMBixUVYkF7DoX1POVsNevHiuguXKCtQPKz1xzmr+tO30mj
	 2Z0O0ywsbe8EGYt17W4HhaxD3gmt/W20UjIIM1R/j4DB3xl8DIWRboHDFiurOLIQrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="SdfSF/V7";
	arc=none smtp.remote-ip=57.103.64.251
Received: from outbound.pv.icloud.com (pv-2002d-snip4-11.eps.apple.com [57.103.64.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1EA606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 15:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=SdfSF/V7
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPS id D57841800176;
	Wed, 30 Dec 2026 15:47:40 +0000 (UTC)
X-ICL-RepId: 01a2c7a2-bc4f-7cbd-a3d7-caa8ffab065a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798645662; x=1830181662; bh=Y+tkY1hQarcVqBim4yizCCH1ezceuePfVh7G7uC6J6Q=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=SdfSF/V7YE0uYRr+lbgjWBiCQyyJcNqgvP5TogH4SEmb1KwQg7o27s0PXKka0Wp66gI8NrhSe8yhrMlhRcDipsoPhaRF7esEwQti8r1oPoNBu0aiYY5Iajyu8fMmKRqOOK4kCAwruWaDCzR6/8K+y4BPpAPoSuWcAeICbU2Y2LyqbpAUuYmh0WfhqdPrIOrOQzYtFeIY+XuzXNu+p9zlLd58UjOV92zp1F2Tavmc4zJ+JW3vlttjQNn6l/+Urb9wcOa3xYTjgVdKkzePMZ1aLcNavuya9ak1MqrS9KRvEoQ0d8zD7EfYGCPBEjSrlyZD8AzsmD0d8PGsus0Ow+/XrQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPSA id 48979180010A;
	Wed, 30 Dec 2026 15:47:38 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: i2c-hid: add ELAN2514 quirk and salvage misaligned input reports
Date: Wed, 30 Dec 2026 21:17:26 +0530
Message-ID: <20261230154726.15998-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228113017.14200-1-me@ciderboi.xyz>
References: <20261228113017.14200-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2MCBTYWx0ZWRfX8UtfNPY2Zynw
 HNS4Eag7RlullFu4C64ognCVv69ys80kVUn87iDBZiEP+MwJouayckOS2kOnyhGOOdrkbguDMP0
 1Dm7PXLtX7N0iYAj4qfmIxVY4Xmotyk=
X-Authority-Info-Out: v=2.4 cv=UazE26SN c=1 sm=1 tr=0 ts=6b35279d
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=yT6sIdzOf0r-iBnXWO0s:22 a=SUtkaYZUAAAA:8 a=QQ34bhxabdRqwzuWEm0A:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: L2kamN0MZBwqpoilUajajcsR7w8RAGfc
X-Proofpoint-ORIG-GUID: L2kamN0MZBwqpoilUajajcsR7w8RAGfc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2MCBTYWx0ZWRfX689007AVJgQQ
 /2eT96DibGLCcA+F5wCbI/bCmjHKUkM53djIJILgtn3YfmgxXIaLmaWZxbqD1nhzsTcJVBAP6nt
 IsrInda+Ttd0w0q5GFq74SZIkPYwDznl0AQFeYaUmMFGTlCK2MeP4uuGibZxELSv3P7Z3QShpPi
 T2WvHsO4gTQynM9Fq3dk0uhwYODb5IAojU9JacyT4grvGaJIRH6LUNhaaF/dWNCO8zxMfEwl1ZN
 lJB5Bgy63B7KGwXpndFe2BLF0bYd7sgdL3YjurZk5uRjCYuNIGMCwSTArnzFcEmf+MYAdl8Lc4e
 eGactd+/CjWmCgiDNmJJ+5beF9qxQtrdWLZqoUsdnoVYESNXAgPbi3o2fZUEw0=
X-JNJ: AAAAAAABqMr5tPg0iUCP4gCf8vddbMS4AXGsaEzpFqSljatZtbU1UPWL5vTYkPwZ9eG61D
 dkJvJuBCgLKUb/6OYz132LTdrXaCfTCgLGjkrPxeLSn3hDCdMyKeT5QkD6wlYt6j3bLSn6
 qXfXNSXzTWmPBM9WL1OZEWY2Bg3+H2PJXRzN2CXAaT9mCwhkmTWg3B7I5HX9DpNsg14DYL
 IJxeI1Dl/aVy0Gx8Od5rdjJzH2soACAIiJPYwaquYfDpyXEjt2Z3/RL6hFKaLtsvCE8Q5O
 8xgN5iW1qJifdA8n/Dw0HDYWnSUPbSC/tII3FlkV2HneuAfQz1r5zud3Sr5RA0kEwmNFx1
 JEGjgvE2mjU9DhD1xMmiUF5121rrF+2wfqRQg8lokKsDpBPLn5d83If6ozvDIBF4Le5Vfx
 HzkFg+ufh+J3rVp528xYe5sus3J7DQvOc16xy3fKK7aEqIxzTUbRy+ZweSRFcj0BKU4HWi
 gltJspzkq3ojBImweslig7HTPI+Unxsi3cWz4U405kQWaXGRYS8HGyf2ozPC5B/f8V3aHQ
 noUUKYDpVopgTJpo3YLIbo2FvRjYcpmBHty0DZzJSfH1xcRd6oqbfqIkkB4cleNSO2hfqL
 Rxe+hQXCKknDJnSMAj7PcW9s0dzzgEOFlyuZZIKczM9jSVGM2qCnsO7p/foGiDixMFOVsg
 8TxSVu1JcGiJh8TTXdX/PV2aqykjUtAj8rRy6cbfVEjFcWlewvwnYNEL+3IrFKknKmf+WX
 7sIiBYYlxKrIf742eDm1GYvoTaEsBLVqeD79tRFbjKrID4SigY5a0S664yIjeJoc+gyLSb
 krl3YwJ2Vfzkr1KXx3jesHmmg3IlSYDPi4ymehQRIj1uMDAAdm+Yr+6shMeycaSFo7vneW
 RNCG2chopmCO3OTcnBOlDZ8bCjH/25q0YndXXHcSQxy8y3GL78oD+WIW8cIJg/LTxBEr3z
 ysAjm9jlozVVkrAUrXeeIitCLcYdINpNuvEzW0l3SorzLQD/iq1xmwELPRR2UpIxwFd6HK
 tUT+i2wr3QPqaw+tPC9AdhjEDjMrxoWwwhYRuPftzkUsua7hJ9V0PfD8rRjePnfp/35cf5
 W92RS6BNS/qP0iG0VYfeuiTuUwvGxlvm06VrRQDFZegss8nv3gDMBt0f2KueEJG2pkBgAU
 lDnangbCfCvLlc0IKzmIfCtB2FUOPanz774EZalzD6zRa1gm6VWIiQ1bgfL86+8A==

Some ELAN touchscreens (ELAN2514 on HP OmniBook X Flip 14, 04F3:4428,
and the sibling 04F3:442A) raise their level IRQ before report data
is ready. The subsequent I2C read clocks out 0xff filler bytes and
the actual report starts at a non-zero offset. The first length word
can read as 0xffff with multiple filler bytes or as a shifted value
such as 0x1bff with a single 0xff byte, so the whole transfer is
dropped. The generic ELAN BOGUS_IRQ handling then treats it as an
empty IRQ, which leaves pen/touch reports severely throttled.

Add I2C_HID_QUIRK_SALVAGE_MISALIGNED: when the initial length is
invalid and starts with 0xff, scan offsets inside the leading 0xff run
for a report whose ID exists and whose length matches the input report
descriptor (i2c_hid_get_report_length()), then move it down so the
normal handling can proceed. Accept a zero-length length field as a
misaligned reset completion sentinel. Leave the original length intact
when no valid report is found so the BOGUS_IRQ warning and incomplete
report error paths still run. Candidates whose length does not fit in
the remaining transfer are ignored. Add quirk entries for 04F3:4428 and
04F3:442A combining NO_WAKEUP_AFTER_RESET and BOGUS_IRQ with the new
flag, placed after the generic ELAN entry so the product-specific
entries take precedence.

Tested on an HP OmniBook X Flip 14-fm0 (board 8D9F) with ELAN2514
touchscreen/pen.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/hid/i2c-hid/i2c-hid-core.c | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c-hid-core.c
index bf54c61..2242166 100644
--- a/drivers/hid/i2c-hid/i2c-hid-core.c
+++ b/drivers/hid/i2c-hid/i2c-hid-core.c
@@ -52,6 +52,7 @@
 #define I2C_HID_QUIRK_NO_SLEEP_ON_SUSPEND	BIT(5)
 #define I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME BIT(6)
 #define I2C_HID_QUIRK_RE_POWER_ON		BIT(7)
+#define I2C_HID_QUIRK_SALVAGE_MISALIGNED	BIT(8)
 
 /* Command opcodes */
 #define I2C_HID_OPCODE_RESET			0x01
@@ -153,6 +154,22 @@ static const struct i2c_hid_quirks {
 	{ USB_VENDOR_ID_ELAN, HID_ANY_ID,
 		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
 		 I2C_HID_QUIRK_BOGUS_IRQ },
+	/*
+	 * ELAN2514 touchscreen / MPP pen digitizer on HP OmniBook X Flip 14
+	 * (04F3:4428) and sibling 04F3:442A: the device raises its level IRQ
+	 * before report data is ready, so the read clocks out 0xff filler
+	 * with the real report starting at a non-zero offset. Salvage those
+	 * reports instead of dropping them. These must follow the generic
+	 * ELAN entry above so the more specific entries take precedence.
+	 */
+	{ USB_VENDOR_ID_ELAN, 0x4428,
+		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
+		 I2C_HID_QUIRK_BOGUS_IRQ |
+		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },
+	{ USB_VENDOR_ID_ELAN, 0x442A,
+		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
+		 I2C_HID_QUIRK_BOGUS_IRQ |
+		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },
 	{ I2C_VENDOR_ID_GOODIX, I2C_DEVICE_ID_GOODIX_0D42,
 		 I2C_HID_QUIRK_DELAY_WAKEUP_AFTER_RESUME },
 	{ I2C_VENDOR_ID_BLTP, I2C_PRODUCT_ID_BLTP7853,
@@ -529,6 +546,28 @@ static int i2c_hid_finish_hwreset(struct i2c_hid *ihid)
 	return ret;
 }
 
+static int i2c_hid_get_report_length(struct hid_report *report);
+
+static bool i2c_hid_input_report_valid(struct i2c_hid *ihid, const u8 *buf,
+				       u16 len)
+{
+	struct hid_report_enum *renum = &ihid->hid->report_enum[HID_INPUT_REPORT];
+	struct hid_report *report;
+	u8 report_id = 0;
+
+	if (len < sizeof(__le16) + renum->numbered)
+		return false;
+
+	if (renum->numbered)
+		report_id = buf[sizeof(__le16)];
+
+	report = renum->report_id_hash[report_id];
+	if (!report)
+		return false;
+
+	return len == i2c_hid_get_report_length(report);
+}
+
 static void i2c_hid_get_input(struct i2c_hid *ihid)
 {
 	u16 size = le16_to_cpu(ihid->hdesc.wMaxInputLength);
@@ -550,6 +589,47 @@ static void i2c_hid_get_input(struct i2c_hid *ihid)
 
 	/* Receiving buffer is properly aligned */
 	ret_size = le16_to_cpup((__le16 *)ihid->inbuf);
+
+	/*
+	 * Some devices raise the interrupt before report data is ready.
+	 * The bus read then clocks out 0xff filler bytes (possibly just one)
+	 * and the actual report can start at a non-zero offset within the
+	 * same transfer. Find a valid input report after a run of leading
+	 * 0xff bytes and move it to the start of the buffer. Keep the
+	 * original length on failure so the BOGUS_IRQ and incomplete-report
+	 * handling below still runs.
+	 */
+	if ((ihid->quirks & I2C_HID_QUIRK_SALVAGE_MISALIGNED) &&
+	    ihid->inbuf[0] == 0xff &&
+	    !(ret_size <= size &&
+	      i2c_hid_input_report_valid(ihid, ihid->inbuf, ret_size))) {
+		u16 off;
+
+		for (off = 1; off + sizeof(__le16) <= size; off++) {
+			u16 len;
+
+			/* Filler bytes must all be 0xff */
+			if (ihid->inbuf[off - 1] != 0xff)
+				break;
+
+			len = get_unaligned_le16(ihid->inbuf + off);
+			if (!len) {
+				/* Misaligned reset completion sentinel */
+				ret_size = 0;
+				break;
+			}
+			if (len > size - off)
+				continue;
+			if (!i2c_hid_input_report_valid(ihid,
+							ihid->inbuf + off, len))
+				continue;
+
+			memmove(ihid->inbuf, ihid->inbuf + off, len);
+			ret_size = len;
+			break;
+		}
+	}
+
 	if (!ret_size) {
 		/* host or device initiated RESET completed */
 		if (test_and_clear_bit(I2C_HID_RESET_PENDING, &ihid->flags))
-- 
2.56.1

