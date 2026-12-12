Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046691;
	b=G63vV5x6uEhCcxXpCAuVhuf1npqIYgCEIgcvTWzcnaqql+F4kvDGwi38xgLY6dlbDcJL
	 Dd9F8/85LBFTr0umq0Uhtp+63p438r0FWtD4jfgnprKvSy+YPcgwoRce+4dagbBkfmydI
	 HEsADK80of/bZsEvNcZnxnWnCVksSokNwj9UqdoALHY8Lrp9/yJJCZ0MKWwwMpJ1Js84G
	 Ht6elN9nGxtqIJrUrJwyjFU9erEKH9ORPYD03BUsVN70A/58EU69v9Vqfk9IGWLOobu8/
	 6eyH+UCLoDpag3MVuOBdphaFbhks8/8o61pkwHlDYdnMAwZfUosEXPqLrcc0WOGMKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
	b=MwLx/bNwUSFQQXgZ79qUAmHR5BPsBxspWkGHJwxw01/j1gHIDpEzZ/4rkfn5pYs86Q6M
	 MjlNzjr4+F/bIMw9PraMTyfqOllPjEPdCahxzfK8v2wLRQhrTmjdAiHcNQuyPBh25dgSf
	 O82K+uN+eKLj5902bwBA3fIvNFXEZ79EvfRUAjxfHhJxvBc0Eabz/r2cZbcF9YwkZLoRU
	 SAryaZxYH+jYliWdeCaRwfoS5CkjPtMrUtF817ln5D00kI3zDA3cAiQVmFx0Xt/rkEQJt
	 zH1Iy+b9HJALmvOJgQi59CBMsBx5bD4yEIA+ziysqdFWvJ+uTVrfl760oN79/P7zGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1B606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D1B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so11261625e9.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046690; x=1797651490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=nCrwrNUOaxT+ASauAij59Fh7QzRrrbv1wEsKW3/Ssq9GS/rJlAGkUOdR31Sgn1K+ie
         GkLvE7pMjF81uDUx+NEd/emTfOw+aQlVGM5GvUr9zgaIV5JF9DJP1VgdvX70riofiLZU
         RKLJ53wPGGs8iN/e0RAIgvceLcUPELrYC06lPN3ApOrZMme1ip9XbLIbm6JZR6H2Gp9e
         vYH+ZUw/vyYXZzYaTgfDXGRtbOZEMDYsfu2+vxvBAqG++ZjifZ9pD3WKTuSERl9KaSpl
         w9/b776QOdhHuHWY5fRN/AkFFKz+jGT16HFr4xsprabATgmlHdJGXp4rtZEpRzbNBjJT
         YQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046690; x=1797651490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=fQ6lWvl/fHu3wSaDSL2maOduLIje7VXmq3agucKYlkiiUl94RYA9O2RcCUcBNUEmfY
         sWhGjsrimlsZ+1CfL5eguyuJz/JW+FM1uyyzg3I6sC/HSiDLdIKlIq4Zghvswz1cK1U1
         9R6ZonJD+Pbe6TTPzSXrLxf90tggPobQpQv2aAgbjfmp2Fpe3mRD25BNDLXl7ryw2kDL
         H7cN4CEHlqKJz3qmf+LUubbk/npmaz3o/Rzl5p6FQWclLoooozWBA7pwSviibwFpbtqZ
         qkOySADVmvsW+63y75qMt48Q3F5oOkZUlSU5KRJJArkQyVQNJ6Mh4i0g/0CpWqEZIlxU
         6Z5A==
X-Forwarded-Encrypted: i=1; AL+hErFeLESUAEUoWFwin4EyIl1rZ+5k4ZNeqC6zfP4IlBTFOH2Sm92CODcMe5MA+iolNLcgEkU75ucDoKaroA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+i8eEPX4JtOk52T3pB3EUC4TvR8T3nmy0rNzCIqWXCWYOZLXHI
	LhZMhBb7cAMJzUsgS+IVl6EtaYGlgIchW27MXxyiS/gSR7Pl+gIWPqAz
X-Gm-Gg: AZFdTZfJUA8NlYhBPXs4I77xFSuZg8hkAfUK+E2T/UGkzgvkjXgCbgf1/QnmljuI0GK
	XAed4M7pQKWE3BjB3M3JrVr0k3+38FGqIHJCQ7bwqGg8stPOEsbjoQWULNGAYqx2WVR5EQSO43y
	x5v4gpE7n4ot9OWNesGLq9UWjk+TaYNOas1XN45b5UjMBB5OLeLKCHRV0CD/q4WloPMpqBz6bfb
	PQeq1oJ3g27Af+ylrplUAySoAG9zuhZ1y5K0CXyQw0YMQECik2o7fFu9gZ1nnmwqHV042TGdhxk
	cohovgaYbAcFOKEoPX2N7etLuPFoyVYZ/aoOKvVH3eOtBCCMk5gQHXEx4QveIFLSNwUgDlkE/Dv
	Iz4VRBG3ZSAc5yyIEhSaHymFmR3Gzh0ldnpNnJNvxYMq3XAtGNMnQwkV9ka3pkwUwlBZXGj7Bos
	DGsahPkLd4ys612SRz9vtdiVQ1J/NWwEu7bifn0qRv/yFvwTVcx8Io+6UGV6ud6NAEMqF3qvW4U
	3V2gZ7y5vTUEFGzecg4Dz567tY5ZTNm5WRcDm+bq4H6ySsHyTVrDj0euuD+BJgj81kbO/dIlC7A
	Py/IbcUBPUpqi3HaIZSFO4D68FDxJ9gJFXXkAkFuANecFhKYmp0Fa4Eca+GLPhdOWG1mS2K2yWY
	9rg/M23p3UbbgNkJlExhoN57+vw==
X-Received: by 2002:a05:600c:4e56:b0:4bc:3200:f773 with SMTP id 5b1f17b1804b1-4bc3200f8f3mr24529195e9.10.1797046689421;
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v7 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sat, 12 Dec 2026 04:38:01 +0100
Message-Id: <20261212033807.32422-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Panel and touchscreen bindings, drivers: no functional change.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Abdur Rofik (6):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 829 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 586 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 360 ++++++++
 12 files changed, 1957 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

