Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690390;
	b=KJCfTpEYN/BmoWfLVZomKatHt6agN7fvH4mUqlPExre2taAgMf4tW440BnVgmEFrMGqy
	 h9SZfJ7zREeWn4m2JW3pLW+xhcLbh1kV7BPTbye0V/OL4UTpASV3NRapqi7QzaQC8OSgU
	 JsXLOiwj25eucyi8jm8h+QNMS9RgkIjVpzAWytaZyP0TZ14JMzg7NCKfH6PwcXcP7ofoc
	 or/NdM30/Sr8vgqMxQt+89F8DLob30AcAIMmaLjBOUhxFuTKtbdHxj6/H2S2NOd8gKXW0
	 zsolz099U6gJa/roixR45krEAI7fzdfW8SYrBsTZuVf+kJbfv5DI3IZy66hueKbRVaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690390;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=47ICNjvoV7cZFHFPlpNWJCz9HIpGhDksgb7CFTA8D90=;
	b=GFj05XsqE5j5Btcdn+ZKGml6j75zxIOWw1iu+VJjgtAhkzK/Y2FHMjo03NFb1ynW5W+j
	 qES4YfLWSYVdxXVir8SH9lZ5X+rd58YqbJKtbtKVw2wls/LOwLb7b954i0FjLQ8OIqA4c
	 AoeBy8pTYbDllOASSVxEHYlS4oJqL8rtNnGKGqKsODzpUedlduAJgCStykPBdduUZSRPi
	 45jU2s6YrKlFiHNrRK6ywTevDR65Q2tyxfvfeng7Mk4vxvb/uXtT0a1UK52NT9GKcTcwz
	 RZKm7UDolg+Xe1bfgIh6IzwG3xB1+959VoTBX2Jhcg5AJo9mx3y5bQUYqhcdtPPSS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LKRSHn3X;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 116D2606A31D;
	Tue,  8 Dec 2026 00:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LKRSHn3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=47ICNjvoV7
	cZFHFPlpNWJCz9HIpGhDksgb7CFTA8D90=; b=LKRSHn3XNJCvkkVSfKMaKZg2mu
	P9rCoRFRLtBbXTtoj7upYKWuhkJCkEi0cJNxl6mQXE7qSkjFv3yqeIe1sKOG7+yJ
	DdbaYmU0pmgxwsOtPhDKpJS55xkYtMWTsruTakOlfCIh0cv3VegXWpIpjLrYzzs/
	zhmERq8k6/+3qxMg4=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB39DjKURdrAco6AQ--.1643S2;
	Tue, 08 Dec 2026 08:39:39 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zeknes0202@163.com,
	26rote@gmail.com
Subject: [PATCH v5 0/6] Input: aw86927 - add AW86937 support and fix the AW8693x register layout
Date: Tue,  8 Dec 2026 08:39:32 +0800
Message-ID: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgB39DjKURdrAco6AQ--.1643S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uF4rCrW3Kw13uFyUur1kGrg_yoW8ZF47pF
	Z8G3Z0ya98JrW2gwsFvw1vvFyjvr4ftFZxAr9xGr12y3y3Xw1Fyr9Yka40vryUCrn3WF1x
	ta48X3WkurZxAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8
	ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr
	0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREOB2sV8CO1HgA4sn

*** AI-assistance disclosure ***
This cover letter and the six patches were prepared with the help of an
LLM coding assistant.  The author reviewed every line and takes full
responsibility for the content.

This series adds support for the Awinic AW86937 LRA haptic IC to the
existing AW86927/AW86938 driver and fixes two register definitions that
are wrong on the AW8693x parts.  Patch 1 fixes the 7 V boost reference
(0x11 programs 9 V, not 7 V), patch 2 widens the AW86938 boost mode mask,
patch 3 documents the awinic,aw86937 compatible as another member of the
AW86927 fallback group with detection on the chip ID, patch 4 adds the
chip ID and init path, patch 5 handles the AW8693x register layout, and
patch 6 stops playback over suspend, close and shutdown.

Only 5/6 changed in v5.  The v4 version programmed PLAYCFG3 bit 2 as
AUTO_BST and selected the hardware VBAT compensation; two independent
reports on one board with two AW86937 on a single I2C bus show that
AUTO_BST stays at bit 4, that bit 2 is BRK_BST_MD and must be clear
during RAM playback, and that VBATCTRL bit 6 means the same on all three
parts.  Patch 5 now programs AUTO_BST at bit 4 for every model, clears
BRK_BST_MD on the AW8693x parts and uses the software VBAT mode.  With
the change PLAYCFG3 reads 0x10 instead of 0x14 while playing and a 10 ms
effect takes 10-14 ms instead of 33-37 ms.  Patch 5 carries Joonhoe
Kim's Tested-by; Zeknes read the same registers on two more units.


Qianhui Xu (6):
  Input: aw86927 - fix the 7 V boost reference for AW86938
  Input: aw86927 - widen the AW86938 boost mode mask
  dt-bindings: input: awinic,aw86927: document the AW86937 variant
  Input: aw86927 - add support for Awinic AW86937
  Input: aw86927 - handle the AW8693X play and boost register layout
  Input: aw86927 - stop playback over suspend, close and shutdown

 .../bindings/input/awinic,aw86927.yaml        |   1 +
 drivers/input/misc/aw86927.c                  | 190 +++++++++++++++---
 2 files changed, 167 insertions(+), 24 deletions(-)

-- 
2.53.0

