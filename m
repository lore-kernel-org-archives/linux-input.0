Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696379;
	b=c7V384ddV0PJhl/gsfOZc56+8iY/7AgBz/IcNuHNhoeDicQumm+gUwg1DNurzU+HthMd
	 3luaeq1R5iziOU92yGaPrwqWXTx+Q/Y7FeWxB3UP7Q6ZdyKtuCa7cU6ycHhdnIqMEThp1
	 Qrtd06mOm781aCemKXC1PvvIOs6HU/EBkfbH4REf3V268sdnfRd2KYo9Tr4hKH7ZdqU+O
	 NaLvkpwZDAB2ZSb7mUiYOVKd1UHLiUwHQvQeWIwaYQoMJSUmHeGp8ccLoQC70ELv/qOpp
	 /nadQskvLn0vGv68uVEq5sVo4WvoY+w8pgMOGPKcjhiirrjljF9r28wkUQYSleUnzNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
	b=wm3a9uiA4MEVXGWXCEwATIeZdRtBiBJM28s6ROHpW/+2ol+qsLZSuC47wTKr5O2ovne0
	 5xJwtCatt6A9gg92l8GuIWHPWMJ4m0SnBOBoT2whtfIA2k3Boap5u2qRDtIV20vlI5gaw
	 EJgiJBfd4uOipd7Essnci6v7VQGdKI0qoZaQpl2NfDJLBMytMnc7XeA8AxMh5nf05qWM8
	 oNuuGvicDHB6LtVIWkUScpM7PKXpWUSFkpd/QD0ULWztj7EIUxTp1FB/0KigT05trXee8
	 3M6Haqa7/vOG13GRl+eji5HBNlOsJjLYuZ2yaXWaXJrUXJgabSN5VMmtFB99ii+2NAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS4k+PH8;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BDF606A68A
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BDF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS4k+PH8
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso5105498eec.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696378; x=1798301178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=jS4k+PH8/fVq9YrNVXRb9mhZbGs/0AfN0yUiprpfzctIQje6saJ3psWRkmdofZ/o2c
         4Y4ZZvHriL0jGcmTzyNP5IHbX1B7f8jUrl4OAKHf7+iaKsJNza2WXyCK6fu/se8G56o+
         Q65lpiAUK8+FfIUlKkFh7b8fYh9FdWKlxzjINNgQiGgtwgzMTfGYYGfs+5N2ES+WosJI
         Hx/h425WmaRDrbUcblX+XGb4Anv5Q3GlxUbxdGsaE8DigxhDYwtcjEIUXAmD72X9Bolr
         34ICo+Nt9g5h/fdxotlo+cEtXpdMP4BC55v5JSu+IO9aRTD8fs/tkqFYlkX79PEuH82L
         ha9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696378; x=1798301178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=Ysuj/acvtR1e3ldy+3TpGOT5FWt8/X1ANYPLcBMruBtRzThKRYtR2h7DUqYtKL7eKB
         hvnoJRKufU6XJUnaGuARAj9CzF8qdKwwhbiWSsI5RPoVurzUdFSS7J/zV0e32tINNN6X
         7pY4G2xqtZbtwMODO+74wfoqSd3nhMx0MtYh5GqrlFr3otfryQJo6eczfdwl1grEEUXb
         uKzsge6HSfE0bozdMJdYCUgttDMTvybqUmdxW2p+U60Fl6B/LWkSn0goRXHDGEKqiYwr
         uu0APB1BIN2IwGDjFy9pa8rd2QTBWom8dg6N48nj2ExFrfadBdabFMTSFJOKZT4Iij71
         cJkQ==
X-Forwarded-Encrypted: i=1; AL+hErFT9GruR+mZwcqEGSCmdMUeJWjPO3SMKd+dDUuIltQepotCgXQ9i33Q9qMEuVNx38VwHPbTObUQuOqaIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGHNefTkvAiU/8g8o3NJHVWnFe5IHd2lIRdnBi5ytpVNg/zhP7
	an07KvW1n2Auz4j0juZQqcEC7J8Cq4p/eWjleOt70Xcl7MRGsPUSAGbS
X-Gm-Gg: AZFdTZc7kEuA8mbtG/DWgiwRj5eo33p2RYbpZB0F2Y75AfJdqZFIVl5Q3cYPc8WP6F4
	ObhsVc1p6p4DMXfL3pNaablw/tRxjiSw0wRDZeGGBC3wZGXrWy0ugMJwYmLha0kpv82PlUYxb36
	WrhWIQVarop5mWgtbVm0kr9ypuDbJ06aZifA9VRMwSgvXIDuuy8bJm6tjQWPxlVLrPEPYhgkYom
	oS3N/HJ31pc1lEzo6mMh+BZvQMgkXo76qIGZsBEr+P2JhTCYkoJZ/kPrciE8HkbBpTxA5zMQI88
	RESWRt3t212bh3F/5mc956sGiOZR5ydGVIRW9hf1fSPjCI66AwQwQgsTXAss7h095gws1I5jD+L
	UbNF4wP8eTa/u9pFBBZxgQxeZn8pY7rPPVrlRgYwmW1fOjDSq3mtsAH7ii70rgBo+wzBzh5pU3J
	npRoWdd2DdjFZu0XbZ1AChMDT6TY6y7RgPaz/uiGg2oHaL79J6wShfHbnwrBBVDJh7bZ4m+V1Po
	gATV7/fYOYgiCxGOZkVmT9n2LVkohiQdwPZBlZurYSokvlh+sPhRp1Q2JRWgUwyYSdgKNa7nuiW
	UQ0wvhDbQHfWrTh+8ePrCm65ZTB4IFqJxfNEfQGRubg/+s4Hjsdb78HE4qgKmjhzRT1FMcynCVQ
	WE64KdBNp45YIruKo/U9t
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr2992400eec.2.1797696378156;
        Sat, 19 Dec 2026 08:06:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] Suspend-to-RAM fixes for RK3588 + SPI-connected RK806 PMIC, enable PMIC sleep on RK3588 Tiger
Date: Sat, 19 Dec 2026 16:05:48 +0000
Message-ID: <20261219160550.2496966-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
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

Hi Jakob,

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Patches 1-3 apply to all boards with an RK806 PMIC
> connected via SPI, which includes most RK3588 boards.

Results from another such board: the YourLand CodeBook, an RK3588
laptop with two RK806s on SPI (its device tree is in review on
linux-rockchip). v7.4-rc6 plus the board's DT and driver patches, with
patches 1-3, Sebastian's dw-rockchip system PM v9 and inno-usb2 v5;
mainline U-Boot v2027.01-rc4 plus board patches; upstream TF-A
v2.16.0, no Rockchip BL31. For the NVMe, the PCIe SMMU is disabled in
the DT and the kernel runs with pcie_aspm=off.

With `rtcwake -m mem -s 180`, 5 of 5 cycles slept about 2.5 min each
and were woken by the RTC (HYM8563), the NVMe came back every time; the
power key wakes it as well, and its press is reported after resume
without "Failed to ack" or "Failed to read IRQ status". CPUs 4-7 were
offline for these runs, see below. Tested-by sent on 2/4 and 3/4.
Resumes also log "xHC error in resume, USBSTS 0x401, Reinit" for one
idle xHCI controller, which I don't think is related.

No tag on patch 1: the power key does wake the board, but
/sys/power/pm_wakeup_irq stays empty after it. Mainline BL31 enables
every GPIO0 interrupt as a wake source (WAKEUP_GPIO0_INT_EN), and the
RK806 interrupt is on GPIO0, so the key wakes the SoC whether or not
Linux armed it; these runs don't show anything about patch 1. Happy to
test its v2.

> 1) Upstream TF-A does not complete suspend-to-RAM on this board yet, so the
> tests used Rockchip's BL31 (rkbin v1.47), configured through a small
> out-of-tree driver. The plan is to get suspend working in TF-A instead.

Upstream TF-A v2.16.0 does complete it here, with one catch. Since
d2d6928641 ("feat(rk3588): report actual measured PVTPLL clocks", in
v2.15.0 and later) the SCMI CPU clocks return the measured PVTPLL rate,
which is never on the OPP table. At resume, the first A76 CPU (CPU4
here) starts its cpufreq policy again before the SPI controller has
resumed; the cpufreq core's initial-frequency check (cpufreq-dt sets
CPUFREQ_NEED_INITIAL_FREQ_CHECK) moves it to a table rate, which needs
the RK806, and fails:

  CPU4: Booted secondary processor 0x0000000400 [0x414fd0b0]
  rk8xx-spi spi2.1: Attempted to sync while suspend
  cpu cpu4: _set_opp_voltage: failed to set voltage (725000 725000 1000000 mV): -108
  cpu cpu4: Failed to set regulator voltages: -108
  cpufreq: __target_index: Failed to change cpu frequency: -108
  kernel BUG at drivers/cpufreq/cpufreq.c:1536!

Taking CPUs 4-7 offline before the suspend avoids it. With the four
CPU/DSU get_rate hunks of d2d6928641 reverted, 6 of 6 cycles resumed
with all CPUs online. Reported to TF-A:
https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/203

The warning is the SPI core's check for a suspended controller, and the
CPUs come back before the noirq resume phase, so I'd expect your
spi-rockchip runtime PM change not to cover this case (not tried).

> 3) The GPU and NPU domain supplies were kept always-on. genpd powers
> these domains on in the noirq resume phase, when their regulators (on
> I2C/SPI) cannot be reached yet. I'm not sure what to do here, yet.

Same here: four "spi_master spi2: Failed to power device: -13" at every
resume, with this stack:

  genpd_resume_noirq -> rockchip_pd_power_on -> regulator_enable
  -> regulator_balance_voltage -> rk8xx_is_enabled_wmsk_regmap
  -> regmap_read -> rk806_spi_bus_read -> __spi_sync

The reads come from regulator_balance_voltage(), which the regulator
core runs on every enable of a coupled regulator. Here that is
vdd_gpu_s0, coupled with vdd_gpu_mem_s0, both already
regulator-always-on, so always-on alone doesn't avoid them; vdd_npu_s0
(always-on, not coupled) shouldn't reach the bus at all, from my
reading of the code. Nothing breaks here; the GPU renders after resume.

Thanks,
Weihong
