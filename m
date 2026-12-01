Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113726;
	b=LYhI0wH06GT2nvShuBbmp3Gvz01yccqZHvG6pbT4LtAMRbM4qXMcteZCZsbLPdvhiwIC
	 DnrXq0HfcmUF0vrGNsTmEmLERmkt3yqzgaK6ONdFTLTLQX4EXIuQmLcxQfbdnjfZWmnYa
	 UffU3usnlA1PkKso7Oy1/7IUbBCa30Xr1mgiRm3H/gkBU/Zuu5W0BGbvZFUsxZTaX7pwV
	 B1YYlhos1gkOOdLFKz4PPRlsZSx7WoXuOeEPpknYTH/lTywGfAry38bIuDNih7nizoUjR
	 28BzLjaQ8QcObfHBbEQ9qY3oRE7v2pmfsShosnCuA3F1ltGCsVFb49fRd/sUG88uvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113726;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3Ei5FvckZh5Rcm07IyFPPY1BGkv4DsnrzdzPoTRUrZQ=;
	b=ta104j9UQe5JJyJYYMJHwWUQHi83r4yeXeg6Xu4Y5mclRa6uVB/mHUgXyokDcNBOdg40
	 e6Hn2BXzlhjyICWS6elivo0RqSB4MiLXh0wiL0uhO+WcRhMuKJtiQEefqvuzJkSj1SwuA
	 NFaZCYPDwGUX53X235GeefpBd6DhalDpzJ+AfWo+fKEYLv2cm7tspNcimhhOC2DodU2Kq
	 i+FSO27ud6RUroq3ZWpRvylxSrjJ9BOep2J2Kc6Mtw26TLl1Ql69o9wsv7gxZ1SbSjfIC
	 1DUUpyi0f51hpC4AusNMKsYSorOwnqEx0Vub0drkbXA3ArBecJLg2zb+qvr6FLVl08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KjWsbPGQ;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FF5A606A31A;
	Tue,  1 Dec 2026 08:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KjWsbPGQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3Ei5FvckZh5Rcm07IyFPPY1BGkv4DsnrzdzPoTRUrZQ=; b=KjWsbPGQIkjpQ
	x5hBCYgKrvA72uOi3uJm0XvkHNQZHlDFgXasEIzAWgszK4weIP49qG9VZhiYX+sn
	41THjVmquZbp/GGb0ZGRAgrVr2GV8D18I+cnRcaXoMocAmEeZ3qQcKxNmTMhgRrN
	flZE8S8tgHLRQGpy+tT0tATPdwRf84=
Received: from [127.0.1.1] (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXPyQ1hQ5r0ikWAQ--.880S2;
	Tue, 01 Dec 2026 16:28:37 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-input@vger.kernel.org
Cc: hansg@kernel.org, dmitry.torokhov@gmail.com, phone-devel@vger.kernel.org,
 konrad.dybcio@oss.qualcomm.com, kholk11@gmail.com, gchan9527@gmail.com
Subject:
 Novatek NT36536 touch (SPI, no-flash): how should the firmware be handled?
Date: Tue, 01 Dec 2026 16:28:37 +0800
Message-ID: <179611371702.1830771.5623175931444724109@mail.ustc.edu.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgDXPyQ1hQ5r0ikWAQ--.880S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw15Xr1xtry7CrW5Wr1xKrg_yoW5JFW8pF
	WfKF98CFWkGFyFkFyvya10v393Za1fJ3yUKr15JrWvvws8Crs7trWvyF4Dua4Yyr1xGa4a
	yFsF93Z7CFs8ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxAI
	w28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5k9NDUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAasF

Hi,

Context: Lenovo Legion Y700 Gen4 (SM8750) tablet. The display side is already
upstream (panel-novatek-nt36536.c, compatible csot,pp8807hb1-1); the touch
controller is a Novatek NT36536 on SPI and it is the last missing piece for
the tablet under mainline.

Unlike the parts currently handled by novatek-nvt-ts.c (NT11205, NT36672A),
this one is a no-flash part: after every power-on/reset the host must
download the firmware over SPI (the vendor driver loads 4 partitions into
SRAM and then polls a boot-ready bit). Without that it reports no touch.

I have a working local driver (926 lines) on 7.3 mainline, and I am reworking
it the way this family has been accepted so far - by extending
novatek-nvt-ts.c instead of adding another standalone nt36xxx driver. Four
patches are ready locally, not posted yet: transport ops, core/i2c split,
SPI glue (address byte plus one dummy byte, single message) and a binding
update allowing SPI. What is left is the NT36536 packet format (16-bit
big-endian coordinates, one byte packet checksum) and the firmware download.

The question is the firmware, because I would rather ask than write several
hundred lines that cannot be accepted:

  (a) firmware-name in DT and the blob in linux-firmware. I checked WHENCE
      today: linux-firmware currently carries no touchscreen controller
      firmware at all, so this needs a vendor redistribution grant (the blob
      ships in Lenovo's factory image).
  (b) firmware-name in DT only, with the blob supplied by users/distros, as
      goodix_fwupload.c and apple_z2.c do. Driver fully upstream, the user
      has to extract one file from the stock image.
  (c) something else you would prefer.

If you would rather see the 4 patches posted first and reviewed before the
firmware part is added, that works for me too - just say so and I will send
them.

Evidence for the claims above, all checked today (2026-12-01):
  - panel-novatek-nt36536.c upstream, of_match { csot,pp8807hb1-1 }
  - linux-firmware WHENCE: 0 hits for novatek/elan/focaltech/ilitek/goodix/himax
  - prior art I am deliberately not repeating: nt36xxx v9 (2020-10-28),
    v10 (2023-08-08, Konrad Dybcio) and the 2024-10-15 SPI RFC/RFT from
    George Chan - all still "new" in patchwork, none merged

Disclosure: this message was prepared with AI assistance (the author reviewed
it; the measurements, the code and the decisions are the author's). All
statements above were verified on the hardware or against the trees cited.

Thanks,
Qianhui Xu

