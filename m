Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457432;
	b=BqkVyglxp2/9cgnQHefE3rVHDJ0A4EmDmDEasnOtAR9peDS8EbTS9xHyIzmsD7UIWR05
	 3xvZ52zqj3xPYgPO939/hhTIMv37DkzNjEfELIuUIxQpIgUf7Ll+xgIDR74zoyE/zjTEn
	 1MuTgqRlGuGuFLnP1B8uUYu3opZLLSObs7QDZsMGLuuWF94h37G5idNIzmKWIkr0GDd0d
	 JZ9JMa243yXzR6/OeoiojW/fzUJN1G0DZjarVK+0NACzk/0oZd5Xx1BuNR45IOYzDxvMZ
	 lIfMZNpOrsWFRFZMYd6YGj+dMzvU63SL5s251xWcNNk1KfBpZrOerkrXkXPBEerhTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457432;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=oxx3xCyWv5u9P4GHbQFntctb7kOuJKtXNq8HkY/4UIw=;
	b=5Aky5iRgjcxXv1R2K2Sa3DJwviIQW+JrEhkQwoZIZz/lfYdwLfr0a5i0r6tCqjCLG428
	 Rve44aqK+dwlKaFhRvd9RKpCSxGB0CmhrAkc4IEDz5JI3ODtILKSZloAgRLFl/5sT/RMX
	 Rpm/fSBTcl0DnydlvuKaj6udK5YDbvZ0cdjzhqI7WfaXn1Np1YVTHFMhYoNH5IrwuWjxY
	 LPPqVymKBqKhTfu81RCMoJ5cYxx7B7Ktrc7cJQT6WXqvmw+zEwN8lCVZBVB77Y2XVaAy7
	 I9hx6gZ7+BC2PK7wyp/pMlmVrx+41/MfBWufPpNtPOiPgn9sDRvaNnmju09lNfUXhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=OjAFUFYM;
	arc=none smtp.remote-ip=57.103.64.13
Received: from outbound.pv.icloud.com (pv-2001k-snip4-11.eps.apple.com [57.103.64.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8D7606A687
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 11:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8D7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=OjAFUFYM
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-6 (Postfix) with ESMTPS id 7EDC11800172;
	Mon, 28 Dec 2026 11:30:30 +0000 (UTC)
X-ICL-RepId: 01a2bc6a-91b2-74da-9c35-d9d1680f6c68
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798457431; x=1829993431; bh=oxx3xCyWv5u9P4GHbQFntctb7kOuJKtXNq8HkY/4UIw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=OjAFUFYM+PXExuSwn0SbnkvPnAz/yr+ho15Tsl/kUzuYp7ok+smaWwU50aWagTzfqQABUOTnJf/AO4/odUJC+CP/4NT/4cj0iyH03/jLSVa+PczWPeuwmtn+C07amWnYIldXOihHamRgdIfnNCh3Quka0wfyH7h10VbAEfoUZtJ5X/fPe9BwED1TdVzZ02YsheOId3eUM5Rm/lcGhsc/GBdpCwa68OIeU5wMvtMbo6HtAeZGA02D7IqcUJjD3Oj/gmJTK+9VIfsgMjWDQhf3KZsxkf4qbgk4VX1WpKdhsQeklJgEatcUt4DkE4VALv7SB1MWxrrRoGR4UkY8TAcpmw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-6 (Postfix) with ESMTPSA id 615D8180017B;
	Mon, 28 Dec 2026 11:30:28 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: i2c-hid: add ELAN2514 quirk and salvage misaligned input reports
Date: Mon, 28 Dec 2026 17:00:17 +0530
Message-ID: <20261228113017.14200-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX4uDsIZZ9Q2xd
 SfwiAy8vtaI3iBjnWjLRhhhyAljk1MvAIUXYKykz3piKY/3pYDcCNjxWLj4smv85Nt4I7YH7hqu
 ZaQw5Xo/vfz71SEIJG6NAUsGOyLg+Sk=
X-Authority-Info-Out: v=2.4 cv=GtLXaU1C c=1 sm=1 tr=0 ts=6b324856
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22
 a=aXsEeDYgYa3v-CZpKQ6F:22 a=SUtkaYZUAAAA:8 a=YVBYbI_Hy9pMWoU9W8AA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: PmQS_6PHQc29k8EFjIqq3xH3B7bzk0OY
X-Proofpoint-GUID: PmQS_6PHQc29k8EFjIqq3xH3B7bzk0OY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX/i+l/H3r+Qfp
 9H/m7vRcQR9abZu4i0APR3GgGeRrJIX1xGNCa3mvzdUNJrAuuD82z1WxIB+hlsPYKUFybL4h1O9
 z7tnGkALWUf8FeQWpj58sSQQDdN5brhnkl0CSNNySr+TaQjhBpqUWSWxaH47xfxi4Q+oWvS1gM/
 C+0YoZMANDQZuUOKZqwx/A9OOaatBwy1egSKiyzNcutay10fcEnmpM04m1yOQI5KwnPU0OPNB23
 MzC2U+jrnzhnbAxvUlGJXLZGG6RHQcnl+uqYZYRXtPsLeIFt7kbwRtzVirL2kXYgjoahr5h9Jbr
 +k032vVZcbH6QmMuTYiGy1duOuMyV+DNQGbb3VrqRBl4WSWz6ReFwVj4ChVDOM=
X-JNJ: AAAAAAABcHctM3WvBoWaHz4w1d+w/ZVL62sMApUqHDeXRW0LLCqnjuD1L4pLDOwugXg+ss
 HQOCWdfwMw+yhE79NcMdH8YHO4rPIrEqYYaTeWhPdxVwiuXJHqKRkPd78Y+jSAbUmLuVai
 vTsV2hZIFNjEAIBsJxtfykBFY+Zdm8ClJaS1u5DStHCkKbQQZgSw1OS0IYHw2Dkq4/X9vf
 v+o7Y7Ai9lH7vqrWlsgBSln+uCA68R2FYeOxh3MB+CoNx/1DyjRaV7E93TnfKSaDN4KYfZ
 9AKdNsqWJpOtNRS+RxwFkuaQvGQp4IlFaBpW0fmoO54ml200+aZA7ofL/Fb3aZhul+GCbj
 G51Ft97ziYmdgr7rLET0llvAYg7KsCm3k9Q5XeyNPDIBflGiupomucX+ENUa7pNgqKk3DD
 CaNkKobLsRHZgr8Sq/Hs4x/ILMijTFBzHBrvI+2wXnp25hNNf6PcV+L/NFatqa84oTDkhg
 N3z+3BV/cLM/9nU+Es7DGkVWe4AZus7nxQuxuusuHIjT2csBO3uvbYa//v00mXK5KjLVoG
 U/SgZakUuk/06nhHILt3yruWHmo4JNt8iylEHcyZbfB/5PlMk9mIF/1L4zzmERwtTP1i/1
 /UMcF2c3D1Rt4LLQf4sTccE2dv640E63EfCwxJv8RVPctOpbjrYU7lVsgya+chZss1IgyQ
 4Gh3QlCO1/YoxFYtaSZoYwqKBVbIfbGNxY9uCWXBTiAy/GVWp4aniuegWOULKcvRTDjMGx
 yQct9q8eCxkUJCpLH973WblJHpHupa97ia7ElOBm1Xmcngs7DVDiU2GAV4+BpbQpoFVmGp
 BqR+L/jX0BDvgn2HtOSFyJ1f4hHbMJIpjEgI/y1ln7c+ehDA3BtZkgwmKkKCUKrojn/95P
 wmaFngxM4/Wz83oMCKoZ0r50pvDlJr0oMXaASD3ha3U2BxakixyWOpe0BkbddK4Fkt9C9L
 iyREnlzMkkWuNLugyA+hOpk5GOSIpO8rT1MSBqiAEMLeKm54Km/lJ3DrOBQRJ4ixmlAVvT
 b1XoCyrWfFAAVIlzP8CtoM8437n9VFugUIcBEOpAlAu+eQnqJFpxGB2RtBYKQpkyzB+Lu7
 IIhUH7cl+kzA/GuK7eQDadourFI1uVIENzHDN0u3x8gHBcM13DbHe71Hdm2JE6tlgPfine
 +5BanilthEs5JASbn8GWllK/lTiX4vFwlgBnUhliCDNkui9OzmrJjqFoet

Some ELAN touchscreens (ELAN2514 on HP OmniBook X Flip 14, 04F3:4428,
and the sibling 04F3:442A) raise their level IRQ before report data
is ready. The subsequent I2C read clocks out 0xff filler bytes and
the actual report starts at a non-zero offset, so the length word at
offset 0 reads 0xffff and the whole transfer is dropped. The generic
ELAN BOGUS_IRQ handling then treats it as an empty IRQ, which leaves
pen/touch reports severely throttled (e.g. ~25 Hz pen after the ACPI
IRQ routing fix).

Add I2C_HID_QUIRK_SALVAGE_MISALIGNED: when the first length word is
0xffff, skip the leading 0xff bytes, read the u16 length at that
offset, validate it against the transfer size, and move the report
down so the normal length/report handling can proceed. Add quirk
entries for 04F3:4428 and 04F3:442A combining the existing
NO_WAKEUP_AFTER_RESET and BOGUS_IRQ quirks with the new flag; the
entries are placed after the generic ELAN entry so the product
specific quirks take precedence.

Tested on an HP OmniBook X Flip 14-fm0 (board 8D9F) with ELAN2514
touchscreen/pen.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/hid/i2c-hid/i2c-hid-core.c | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c-hid-core.c
index bf54c61..5d15160 100644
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
@@ -550,6 +567,33 @@ static void i2c_hid_get_input(struct i2c_hid *ihid)
 
 	/* Receiving buffer is properly aligned */
 	ret_size = le16_to_cpup((__le16 *)ihid->inbuf);
+
+	/*
+	 * Some devices raise the interrupt before report data is ready.
+	 * The bus read then clocks out 0xff filler bytes and the actual
+	 * report can start at a non-zero offset within the same transfer.
+	 * Skip the filler and re-validate the length field found there
+	 * instead of discarding the whole transfer.
+	 */
+	if ((ihid->quirks & I2C_HID_QUIRK_SALVAGE_MISALIGNED) &&
+	    ret_size == 0xffff) {
+		u16 off = 0;
+
+		while (off < size && ihid->inbuf[off] == 0xff)
+			off++;
+
+		/* need at least the 2-byte length field */
+		if (off == 0 || off > size - sizeof(__le16))
+			return;
+
+		ret_size = get_unaligned_le16(ihid->inbuf + off);
+		if (ret_size < sizeof(__le16) || ret_size > size - off)
+			return;
+
+		memmove(ihid->inbuf, ihid->inbuf + off, ret_size);
+		put_unaligned_le16(ret_size, ihid->inbuf);
+	}
+
 	if (!ret_size) {
 		/* host or device initiated RESET completed */
 		if (test_and_clear_bit(I2C_HID_RESET_PENDING, &ihid->flags))
-- 
2.56.1

