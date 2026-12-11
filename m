Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017613;
	b=iMmUqrIXgQRQWNGlASpJGJztLrgNtxUApWP4pk2QqH5PHBXnssgmzhicUI5nl0dBHBuq
	 PmYQ3y213KNP3wQ2cKKSadOaVoR7E+tOvNkZV9jSyOix9aNT7+B2RWNd7/GKwYOGLjKvy
	 LclNZSHzCX/7t9yQjY/g6o1OrtapDKy65F10N4/3Sbk/0koavnKZWkt3LqcQTzBlmJfa6
	 WbII1edRV/GJvqBfKPL2npvd9vYqevCP3QGLzQBwHQJY2dA6khnCE5ZBZf4Z0kf4xvoIp
	 ROQ7cy5eblTKy3FnYLjAniPWKJgSmUPmGsQj8ID35CAvlzx23e5/vwDZBqhjIEwNNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ctce72VGbN02Zm5/NgoFL5Eh62OjK1AyI6y4ig4o3y4=;
	b=tu2cUO5sDACYh3QtxDvYYyboYZ8yHZcnL00YTkLMQAUvckKIgFrghg4ericWjmdgi8eO
	 pI3i9KfXxD5RL47no/fZwk8JkVyetVVbxQattZk95a9HpHXGoIvvEg/Hmgr/M74sf01Ok
	 f4qaiGeA1F66DnBhnDEnTT5q9xwfW5S1LiDV42DEHupNO17oBAh2Z6czeyPA2e+xbqJeQ
	 m7EjcoOlfA7S0WyYG2ZDp3AsV2gOIfYigVGKhppDFGXUTnbbw7ZigHvchCrZ+ay6rTUOM
	 peAQKDZfpriJ4gzlt/kbUUZPatq5+wijUMLJM0GidFfMogZKMpAS4bjsOTtjOPCvLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJ8SzQJv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB45606A33F
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB45606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJ8SzQJv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so1920644eec.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 11:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017610; x=1797622410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ctce72VGbN02Zm5/NgoFL5Eh62OjK1AyI6y4ig4o3y4=;
        b=wJ8SzQJvLQ1e7XxmcoUUuRC55qIjreoZHneOra2SX2LB1527AXMT7MlEMPaV+YzjfK
         PRX/6ZCfUjd4AMBf+vY8YwwG0gyW7+mHGuq473pW0kW43iHfD75lNEKNuB4A/m8qv15p
         y1URdcaabXzMpeUrNbGRHrmudQB2jt9yMIxuIgLUPhGlNyw4ZKD5daJb5fN+YR0duLig
         L627Zn4uo+lJLfgIW+rl7OrYtr5pk4kUZ8Nuy8hnO15JwslWy61H5vK8Ul/PM9BRZFCb
         EgsjvfnLFLwissTbMk6dwJvn5yqoiL3Yl5hzx4Vkm0k8Z/SDqp9R4dRmDZubS4gtr5Tt
         zGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017610; x=1797622410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ctce72VGbN02Zm5/NgoFL5Eh62OjK1AyI6y4ig4o3y4=;
        b=IdnKP3aiLaE+d6Ivmqhs9tuTTIBCD/6ql2Hes9VecWQjt3rXhZ/bnZPdxKw/sI+zVO
         WhP+9L5cX8BM1CUwIzuANwE4RpncPmDrmm5RJKL6wmuYpsSkJZjrbV7zVzKz0xTE3FZC
         29/Zzb/liSmiLe8Rs12xgX5lW8E0OQHLpBuX8XuWjcw3Go2Kgzq/hxS17QwAzJIZ9MIV
         DtDBY6n+M+3NyUIje0VYXLN6CY0lEdkTQGzK1GiVYh4alaBWUfXzYhxXzssD+31pAO4y
         L7kpTUp+WR4uhhXG+KdwuFFg1yXcZ90QCjyAFyiIdwsmQ8HFDvr2cIZSQ4AKJ8OeKUge
         NO2g==
X-Forwarded-Encrypted: i=1; AL+hErF9Km1cpMuEQ7CD745OTht39bwqDJO6sQbBNmdItcvAvEvCLcKQex5ekj001fnE2qjNYlgIXxkTb80yBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8fAFmwvOkNnrDhymd6WhU4ygjk5KsCU0niJHZu5ELblTq1ZpO
	KpW+avWQiiGbLVDTvlMvc/i9xFa4KyoAoBnKaRjb8bTo8oCQz0duikzh
X-Gm-Gg: AZFdTZcapeciA77AsTA368XcmtZ4lqqpGIrXkH8WSqFTXcPWSamHFwunkJczLUrKq3C
	819euUUEr4dXZZLzIsO0whJdhgly+fyNyuyQU2+sPqHYTDow9BFuoCv8A/2yTjDRQHJ68rPgvYk
	Ah+jOvk0kZq3ofnGnc2Q3SawWMVVsAIKWunPibK8SmgU32WC+kUnKPc78xvolsXtHrF22xVcZyv
	R4leQ9LsQjZ4GnszpN322vxJGcxifiaTwpSV1fzXQvpEmxBpnph4y3+5i8ZgZWkMPvgeo3LRZR0
	VXZ2vsIClW3VQyofr08nv0QIXlDpfIJ+PxI/CY7sqk1/HCfKtTxUKFUJKsYzvH3+ODK21xGxAtC
	Bh751CvcCWhwFOX/dLtuhzZ5S2VxA/nEIUHnDeH+y9nHT7eSSJnS0dMgyHHYMOLEoF8YnWLogHG
	XR2GNG5Rb6RsEalovSwluEUzZcYRsj2BV/YcZVTfl/PjkAsQyO4vOkzOOzx0wPXEC81ypLkkOQO
	V7XQLzB4K0p46Suqr3SsOFWnaBek8MrT/1OlOhrqs9/Ganu086Wl4y00ngNBlEGas24RYc0y2hq
	hfmduhlRpy6FaEffUdtzU6z5YZID49vxw60iYIJSE1SDrHYY2nCt1Q==
X-Received: by 2002:a05:7300:768c:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-389e36bdce8mr4051419eec.34.1797017610357;
        Fri, 11 Dec 2026 11:33:30 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f39130a3sm427786eec.10.2026.12.11.11.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:33:29 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	benjamin.tissoires@redhat.com,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on Renoir MP2
Date: Sat, 12 Dec 2026 01:03:23 +0530
Message-ID: <20261211193323.4488-1-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <93e7ad34-30f2-4ddb-9fa5-d9150acaf29b@amd.com>
References: <93e7ad34-30f2-4ddb-9fa5-d9150acaf29b@amd.com>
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

Hi Basavaraj,

Here are the sysfs outputs on a normal boot (no iommu= kernel parameter):

  $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
  identity

  $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
  0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
  0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7

And here is the test with amd_iommu=force_isolation and stock
DMA_BIT_MASK(64) (keeping only the Dell Inspiron 7405 dmi_sfh_table[]
quirk):

  $ cat /proc/cmdline
  root=PARTUUID=3a94ae24-85f6-4b9d-bb5d-5de7eb9a8faa zswap.enabled=0 rootflags=subvol=@ rw rootfstype=btrfs amd_iommu=force_isolation

  $ cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
  DMA-FQ

  $ ls /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/
  0000:00:08.0  0000:03:00.0  0000:03:00.2  0000:03:00.4  0000:03:00.6
  0000:00:08.1  0000:03:00.1  0000:03:00.3  0000:03:00.5  0000:03:00.7

  $ cat /sys/bus/pci/devices/0000:03:00.7/dma_mask_bits /sys/bus/pci/devices/0000:03:00.7/consistent_dma_mask_bits
  64
  64

With DMA-FQ active, dmam_alloc_coherent() allocated IOVAs below 4 GiB
and all four sensors enabled cleanly and streamed via IIO with zero
IO_PAGE_FAULTs and zero memory corruption / MCEs:

  amd_sfh: start_sensor_v2 sid=0 intr_disable=0 dma=0xfff93000 cmd=0xc8001001
  amd_sfh: wait_response sid=0x0 expected=0x4 ret=0 resp=0x00000340 (status=0, resp=4, sid=0)
  amd_sfh: start_sensor_v2 sid=1 intr_disable=0 dma=0xfff94000 cmd=0xc8011001
  amd_sfh: wait_response sid=0x1 expected=0x4 ret=0 resp=0x00010340 (status=0, resp=4, sid=1)
  amd_sfh: start_sensor_v2 sid=2 intr_disable=0 dma=0xfff95000 cmd=0xc8021001
  amd_sfh: wait_response sid=0x2 expected=0x4 ret=0 resp=0x00020340 (status=0, resp=4, sid=2)
  amd_sfh: start_sensor_v2 sid=15 intr_disable=0 dma=0xfff96000 cmd=0xc80f1001
  amd_sfh: wait_response sid=0xf expected=0x4 ret=0 resp=0x000f0340 (status=0, resp=4, sid=15)
  hid-sensor-hub 0020:1022:0001.0007: hidraw1: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
  hid-sensor-hub 0020:1022:0001.0008: hidraw2: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
  hid-sensor-hub 0020:1022:0001.0009: hidraw3: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd

  /sys/bus/iio/devices/iio:device0/name:accel_3d
  /sys/bus/iio/devices/iio:device0/in_accel_x_raw:0
  /sys/bus/iio/devices/iio:device0/in_accel_y_raw:-9
  /sys/bus/iio/devices/iio:device0/in_accel_z_raw:-4
  /sys/bus/iio/devices/iio:device1/name:gyro_3d
  /sys/bus/iio/devices/iio:device2/name:magn_3d
  /sys/bus/iio/devices/iio:device2/in_magn_x_raw:-81
  /sys/bus/iio/devices/iio:device2/in_magn_y_raw:-15
  /sys/bus/iio/devices/iio:device2/in_magn_z_raw:-82

So this pins it down: when group 4 defaults to identity alongside amdgpu
(the default upstream boot without amd_iommu=force_isolation),
DMA_BIT_MASK(64) passes untranslated physical addresses above 4 GiB
(0x110ff9000) and corrupts RAM; when isolated in DMA-FQ, the IOMMU
allocates <4 GiB IOVAs (0xfff93000..0xfff96000) and everything works.

Since normal users boot without amd_iommu=force_isolation, how would you
prefer to address this for v2 -- keeping DMA_BIT_MASK(32) for
pre-SFH1.1 MP2, or scoping the 32-bit mask another way?

Thanks,
Gururaj
