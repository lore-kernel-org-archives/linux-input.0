Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302288;
	b=BG5f3TYZMOUxIHJpDozPfhJ1YYxjAP5ewMjVNrplB1ztaudNPrGjiVG9ztx55cnk6h0n
	 vxcRywIWoBcZ0NhdNUWp2SvwslO62PiOvJt30Jc7wcuXTbYXn/0FKYKQK81d2yowarqeg
	 XuweROOzxfQK6nPj/tJMVTxq18JZqYVxHcwqm3Fe1W0OfNv22CSF189SxikLEkIPSUC5G
	 Bnoa80EiWqq2MS9TkDqOOjz7KuRpykr8E3aazy87TFp+3rsDhtFy87jvvMQ0upZRpJkmy
	 F2XKKVjiD4RIAaakCDZhTDKwn+UvfiSoM21bWOcktLBnJDL9evNPnuMJI4X4RZdDviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
	b=YEVujphQLh8DonLJBI3HP19wLkaFozRZeFKr9DqXYSRDs5ILYwDUwGu1TybFOU+vQ8A+
	 NqJO0vE9iu/rlbDXCybtGxxjPAja7T3i19hw9iY2Hzkek4pcUgRLSMQwn/lobJEB9gQZM
	 BFgHQQTkfXEZlxxjT4CjZbwXVWcMjoXob6JRmQPt7b9G9QDrbUrS/wJCbiu+9sAG7CUed
	 Hm63cCWM+jdBCv/pHJvdFCDxWhv8PjSo3X6BV3QqYjGsmMyQ2PCtG0zDeJcMjqUE0YkQi
	 g1i0X0Q7wpGpOpJ6LCutBXryfMWsAl2vvy9HOKhRIHqAUs3L8S9OU+bOuhjrBsXyBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2QHMZRR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008DE606A32C
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 12:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2QHMZRR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so93656945e9.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 04:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302286; x=1796907086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
        b=L2QHMZRRYFS5RezxvU3Ib3G+75efZPy0A19D0bHj8TDIStEZYQMTZlCFezcrB5QrOF
         U3Da0hQ4vvEncdmgK42Ccy7y/4GX/5C1ICElyWR7PLrs1YXtrE3CzAxoCuxnNIR40cFd
         0E6wEC6/MTDGYFcAUxNfkqfeMLzam7HFGpruQzjgGbXZEhy9ePJSNV09n0XCKTBUc2Wy
         A5rtR8FXSvATC3KwgOBLfOP39Hwxivbdsq3k3+plYZS1rW3HJfnhyky86W2snah7F//p
         KbRA+mBmjynd22+pDqiqFllwQqwrNTv28OUY7o/PwYxZxA7GqZZbo85//d4EOA44odhX
         LRjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302286; x=1796907086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAPXjYvraGHKIqrvvBIRv5B3odhK+DGpR2mOwTLQkwQ=;
        b=bbOqZWqt7UN4pkYI+JV/N/DZiTfm/yKhEUBce6pnSZHTxbaLbTgX/uJq7+hXJWm/s8
         kOXRWJuv+kJD8g/LUCZb/HWUL52fdlPHL4me7PQ4F9nJfNF0oYVKP9UWOY3UlrJBgQlj
         IVNjjA1+m6X7ce8CfyU529KHtpO7BAspgmKm5qxEGvjyqe4nFzg4gq1tiMR1wBc4kovY
         //7Y2ZmzxvCpLtJQAewSs7muXJ9JgLCf4ZfYlwD3lgLitiEQDuLNx/TtNkN5aSitklSO
         d61FJgT/WlD/sSreOik/nHZPe6yM9fbu2Qm/dTS5lR6w25MBJTA5RP5JW8wJ4kdiIlsa
         hMaw==
X-Gm-Message-State: APuU4Z8ofnn5UCjL0IrRWzQ4s/1hEuCWozr8elQ76RaqJeoqcxwQz7Ek
	pKqGfloXSel11mpOqw86r84EDV/7gaMijBB2dI1m9JhzHf/E0Y12WrOi
X-Gm-Gg: AZFdTZezJEtLGSa2Qg64wv9hQbP1h8C3ABFzELU9ISbr1zBXvor1awehKoF/41eNPlu
	V5I3T2ExEow0ckH9nwIdsLJUR9yTQwDEEsx8RNiTnhZEsWKxAAYLza73VAs+gagmC92G/JRjjII
	nwIxoJ3UfyjFKjScJY58jFyGHPzzvl4BNs/6JPFQxxw0xtOV+CHROJTOvxaeOGoJJAgfKaYO9H8
	QugHPUpo9dSKBGayxLCoMIb4BFWdM4lQY2e97X+fBvuMrYT98woCX3lnwcj9VNmsa/9AtRilw6f
	wZ8IoHP7WenhQ3TNtyjUYm9mjZzFtcLtVULRqjQLk+Xq6/pHHQruwhmQS8PMy3w6G3iMwK+SekU
	1dBbpXSjVpdCh1GhB/1anUnh8B0LEq1rZFH+fnsYoT/tnShL3ERQpAzUaPnvunPC8AOJn0JBXmK
	URci0MW9BoZCKQdxJoa79AogNsamtOGP4mBh7lIaHoIqhOV88ARrmKj6XC7R+3PBqFqbqmjNgv5
	bjgsEF4CVPGUTIdszH7AywYq3RIq68c3u01bmF7nfV0rNhh/34LmoDHenM0+STLH2LQYY280Qxr
	cVRQg3Cp07QZ8MLIaqV5M8jquw9B8wANDPTNpMdm2le5YVcfZUJv2MLjbjZGfrs7aLYmo9N9Y/p
	Il652MWx7QmpAEjsr5Q==
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bb887ca0bamr763659305e9.3.1796302286321;
        Thu, 03 Dec 2026 04:51:26 -0800 (PST)
Received: from ahmad-HP-ZBook-17-G3 ([185.224.3.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm76430275e9.3.2026.12.03.04.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:25 -0800 (PST)
From: ahmad baghereslami <ahmad.b1995@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ahmad baghereslami <ahmad.b1995@gmail.com>
Subject: [PATCH 2/2] Input: synaptics - enable SMBus for HP ZBook 17 G3
Date: Thu,  3 Dec 2026 16:20:45 +0330
Message-ID: <223fcc5db06a1f50833790b60f7715024c94f75c.1796302238.git.ahmad.b1995@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796302238.git.ahmad.b1995@gmail.com>
References: <cover.1796302238.git.ahmad.b1995@gmail.com>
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

The touchpad on the HP ZBook 17 G3 (PNP: SYN3040 SYN0100 SYN0002
PNP0f13, board id 2706, fw id 2017334) reports that it supports
InterTouch, and the kernel suggests reporting it:

  psmouse serio3: synaptics: Your touchpad (PNP: SYN3040 SYN0100 SYN0002
  PNP0f13) says it can support a different bus. If i2c-hid and hid-rmi
  are not used, you might want to try setting psmouse.synaptics_intertouch
  to 1 and report this to linux-input@vger.kernel.org.

With psmouse.synaptics_intertouch=1 it binds over SMBus as
"Synaptics TM2706-002" through rmi4_smbus (i2c-i801). Pointer motion,
tapping, the physical buttons, two-finger scrolling and the pointing stick
with its three buttons all work, as they do over PS/2, and the LED in
the top left corner of the touchpad is available through rmi_f30.

Over SMBus the touchpad's reports no longer pass through the embedded
controller, which turns the keyboard backlight back on when it sees PS/2
input after the backlight timed out; touching the touchpad no longer
does that, typing still does.

Add its PNP ID to smbus_pnp_ids so it uses SMBus by default.

Tested on an HP ZBook 17 G3 (BIOS N81 01.62) with Ubuntu's 7.0.0 kernel and
psmouse.synaptics_intertouch=1.

Assisted-by: LLM
Signed-off-by: ahmad baghereslami <ahmad.b1995@gmail.com>
---
 drivers/input/mouse/synaptics.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/input/mouse/synaptics.c b/drivers/input/mouse/synaptics.c
index b007e642e..62765222a 100644
--- a/drivers/input/mouse/synaptics.c
+++ b/drivers/input/mouse/synaptics.c
@@ -198,6 +198,7 @@ static const char * const smbus_pnp_ids[] = {
 	"SYN1221", /* TUXEDO InfinityBook Pro 14 v5 */
 	"SYN3003", /* HP EliteBook 850 G1 */
 	"SYN3015", /* HP EliteBook 840 G2 */
+	"SYN3040", /* HP ZBook 17 G3 */
 	"SYN3052", /* HP EliteBook 840 G4 */
 	"SYN3221", /* HP 15-ay000 */
 	"SYN323d", /* HP Spectre X360 13-w013dx */
-- 
2.53.0

