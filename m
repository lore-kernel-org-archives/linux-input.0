Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010487;
	b=V4h+5WESCocL9Kwak570332eouwKVQ764DLrEiElzWf5T+bvqD9H8emoEVvlujMMFJgz
	 UmOwdaWmjF7gdS9wgp7u2og6nzNtLOCM1iV1tNHTXLxnQdUB/QUY44GiDn/mz4TlHQ0PP
	 ol2dVKNTyaFPsWH3WOyPmCxyUVPTGxKuPXxkotC+MmNWaoeAzNV0g2ZnCYxndjs6H1oyQ
	 SXdxjThQwCV+fknEq1AYcqXJx6GDizCvau1nFIXh53Zy4twXy2CDQbvj2XVehCZrdc8Wp
	 Ehf0ZtVg7EPYH4cs7+xOWZY/dzAf7ATmHuv1Tkg3iRORqUfLjDrW1n9qBiEr/qQzKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xrOVSHAygwILZBa6SSbbFFVp+7zcoGs9e6VHJPkEtBY=;
	b=1kJn9kOZJwbGr0VPT1CXdtlb8VfPy2zBISqkJskg+Ps3orgu2aTh+UiOapFKIO4ug49K
	 QGiqnEFF3uJBEsbv4BlKpV1hHQdlplzrx1FlwVy3ev+IsGt+5+xbfZWxhkCsoUR2NeFRk
	 14iompe03FNH1G+vo9/1duUQME5X8Q5WLGCKM07uz0mGxoPUkOU2U5/UAHAcUe0YTF5ua
	 fY3/cT1SRD1MBt5gMSEWElt/y+m2JElXUh8mSwQ/Lf/xIu1rKYVpGu8P42gHjMO4lss+X
	 GuK+RKTgLV3wJlX40GVx4FkTcAj+JKfBHyr+VPdL0ew81YA20IjI/LW3JCP5KG7UZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW+IERFY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AC5606A331
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 17:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66AC5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW+IERFY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1235702c88.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 09:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010486; x=1797615286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrOVSHAygwILZBa6SSbbFFVp+7zcoGs9e6VHJPkEtBY=;
        b=VW+IERFYVLmuVxEEquMR3xRQdanB3XD07Yo7eWENXO9h7cb/L1aRqCwsp1OhexdxEt
         hhQYmWQliL4KX4Rmsp3DD2NzgJrJylGutwZ2lWcUt/wggHj6Vt6NjxBeDjzrKsFno8P4
         YsH0SbWTaiZdBGs0ZSMmhjH4gzQIqBee62gDWH5urfhHwHqFzqPP0QrSEiGXjNVEyj2X
         rj1zipGT4BCe6kc5czymocul7jpPWPg38zgxRkeqpeF5vmTHSkA7Tpkj6Y99Z5gLKC27
         Pn2egaHdD4beLYt/l9oSliZxrQ/NZbW9r3e1V6zwcCQXjLJuwLpeuxduVuBRAIhxoUws
         hSRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010486; x=1797615286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrOVSHAygwILZBa6SSbbFFVp+7zcoGs9e6VHJPkEtBY=;
        b=DnnEf4g0ME6eG/+0SIo7/ESQeyovcJLSUlsnFfYaO6A5m5qdU86KpWDoYPC5a2vAVW
         g8efpr4Ta4g+wzGrR+Rkwb5zIoQR5pQzlt5NkGSscbIr5YnLTo+u0X4+bXBXPGJIbHZT
         /5wFBk4b+phA1ltXjBdm4RiDKzidiBxyJ24qtYlscQyVp/Hy+s6MiuB4c1XQIxBT5jA3
         ipgjtUuLJv+LHYwxXB7UCzk871GLZTiXgSkaPA088sATJBSmghtUdPLY+kmIQhlKMnQl
         bul40RhmblCOIduIr2kB/hkXpvd+WVhfIGLtF5e1BHs0keEVttkIu6QFlWHg8OZ/NvvO
         nPWQ==
X-Forwarded-Encrypted: i=1; AL+hErHQmewGDlEJxR8Tyt7Ab7h0QApNXRG17VZ9ktHMbyu9gmkFOfm4xR7IlY7onM6uFYqMfpcbjk6sbpXDvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIIBip3F7ck4P7fCXtSEIY6ic9dpmFHj0TnWOsZWDOhsmucMyZ
	UNwR+YocF+4yhexhd6HMHcKNKrtRXQuawiFaGluluPEJoe4b/YDwGUue
X-Gm-Gg: AZFdTZfUxtyS6SONN0wvefNFZlbApwq2h+qfoIYh8bORRz93AohMhpUtXZ6wSNdUcaU
	JDXNHJAdsIDdZAcLYM6URGmnQqEOtEK7CEqM+ahk7oEg5awCBN+90o2HczMezoMOv/ByoUcz2GG
	joZipQE9Y4MguJPzhSbjHa3s/mMqdcstseeQ0k/ZcsY03wBQQkOtlyh6U6w3/VSF9HFsWU3mnRA
	Hg7oCrhVsFH0i981zj9dx54n1CsAI8P6wdVuGLMKRkx+59brjwh6XzoJ05ENlXFHTdUEiyxyFQe
	77jhLvwY2nkTGpdOW/TNnNtIrNL4luxgc2rPbVG0UhRjBbVb6al2IyYvgRuzWy7GMdHs0QzMq9P
	wXxV5z54FnG/mVn99HcNrjVs/yiegMTj9bYcQKlGIzqqyKWoLpPymIi+SLEpaaRxbuYn0pbqZtz
	8wAgrnFYcokAbNDvKqv1VXclUnx8EDs11Moh5U40uglsyMs0tUNqjTRvyQGKf+7a+Rp103DHLdg
	qljyKgZFSE8YiIe1349tiQPVZloayNJVdcIxBQuOg8efreOWqj+BuY473B2BuEwxftPyXwnaTZh
	IR9zMT3MTlcfcfKTDYZcDB2RRtJTiJW0p7a05rvmXBdvgQVlLFhmffTq
X-Received: by 2002:a05:7300:6ca6:b0:386:b526:251e with SMTP id 5a478bee46e88-389e35f3bc6mr3304570eec.10.1797010486251;
        Fri, 11 Dec 2026 09:34:46 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d06csm7880735eec.15.2026.12.11.09.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:34:45 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	benjamin.tissoires@redhat.com,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on Renoir MP2
Date: Fri, 11 Dec 2026 23:04:39 +0530
Message-ID: <20261211173439.311097-1-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <46f37649-067f-4cb9-abed-8b408f5b5fc3@amd.com>
References: <46f37649-067f-4cb9-abed-8b408f5b5fc3@amd.com>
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

Thanks for taking a look. Note that this v1 series was superseded by a
rebased v2 [1], where the report-routing patch was dropped (already in
hid.git for-next via for-7.4/amd_sfh), intr_disable was converted into a
Dell Inspiron 7405 2n1 entry in dmi_sfh_table[], and the 32-bit DMA mask
was scoped strictly to pre-SFH1.1 hardware (mp2_ver < MP2_VER_1_1).

To answer both of your questions:

1. Sensor behavior and dmesg logs on Dell Inspiron 7405 2n1
   (Ryzen 7 4700U Renoir, PCI 1022:15e4, 16 GB RAM, BIOS 1.20.0)

   On unmodified mainline 7.2.9-arch1-1, sensor discovery fails at boot
   because intr_disable defaults to true and this model is not yet in
   dmi_sfh_table[]:

     pci 0000:03:00.7: [1022:15e4] type 00 class 0x118000 PCIe Endpoint
     pci 0000:03:00.7: Adding to iommu group 4
     pcie_mp2_amd 0000:03:00.7: enabling device (0000 -> 0002)
     pcie_mp2_amd 0000:03:00.7: Failed to discover, sensors not enabled is 0

   Forcing sensors on with unmodified stock 7.2.9 amd_sfh
   (modprobe amd_sfh sensor_mask=1 or sensor_mask=3, 64-bit DMA mask)
   immediately triggered page-table/swap corruption within seconds:

     get_swap_device: Bad swap file entry 1003a3419fffffff
     starship: Corrupted page table at address 7fd988001280
     PGD 15d726067 P4D 15d726067 PUD 119ead067 PMD 10fa43067 PTE 21484f4000000059
     Oops: Bad pagetable: 000d [#1] SMP NOPTI

   Enabling interrupts (intr_disable=0) while keeping DMA_BIT_MASK(64)
   and logging the coherent DMA address passed to start_sensor_v2 showed
   dmam_alloc_coherent() returning a >4 GiB address right before a fatal
   MCE memory corruption fault:

     amd_sfh: start_sensor_v2 sid=0 intr_disable=0 dma=0x110ff9000 cmd=0xc8001001
     amd_sfh: irq handler fired!
     amd_sfh: wait_response sid=0x0 expected=0x4 ret=0 resp=0x00000340 (status=0, resp=4, sid=0)
     hid-generic 0020:1022:0001.0004: hidraw3: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
     MCE: Killing journalctl:7621 due to hardware memory corruption fault at 7f4fa7e00098

   With DMA_BIT_MASK(32) and the dmi_sfh_table[] mp2_disable_intr quirk
   (v2), all four advertised sensors enable cleanly with <4 GiB DMA
   addresses, with no sensor failures and no memory corruption:

     amd_sfh: start_sensor_v2 sid=0 intr_disable=0 dma=0x8a154000 cmd=0xc8001001
     amd_sfh: wait_response sid=0x0 expected=0x4 ret=0 resp=0x00000340 (status=0, resp=4, sid=0)
     amd_sfh: start_sensor_v2 sid=1 intr_disable=0 dma=0x32305000 cmd=0xc8011001
     amd_sfh: wait_response sid=0x1 expected=0x4 ret=0 resp=0x00010340 (status=0, resp=4, sid=1)
     amd_sfh: start_sensor_v2 sid=2 intr_disable=0 dma=0x9c548000 cmd=0xc8021001
     amd_sfh: wait_response sid=0x2 expected=0x4 ret=0 resp=0x00020340 (status=0, resp=4, sid=2)
     amd_sfh: start_sensor_v2 sid=15 intr_disable=0 dma=0x321ca000 cmd=0xc80f1001
     amd_sfh: wait_response sid=0xf expected=0x4 ret=0 resp=0x000f0340 (status=0, resp=4, sid=15)
     hid-sensor-hub 0020:1022:0001.001D: hidraw1: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
     hid-sensor-hub 0020:1022:0001.001E: hidraw4: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd
     hid-sensor-hub 0020:1022:0001.001F: hidraw5: SENSOR HUB HID v0.00 Device [hid-amdsfh 1022:0001] on pcie_mp2_amd

2. Why this shows up here despite other Renoir platforms working

   Two details worth checking:
   - Historically, the original 2020 driver (commit 4f567b9f8141) only
     called pci_set_dma_mask(..., DMA_BIT_MASK(64)), which left the
     coherent DMA mask at its 32-bit default. Coherent DMA was only
     switched to 64 bits later in commit c45d2b54cc73 ("HID: amd_sfh:
     Use dma_set_mask_and_coherent()"), and commit 0f2039482307 removed
     the unreachable fallback when 64-bit succeeded.
   - On this machine, even with default iommu: Default domain type:
     Translated (no iommu= kernel parameter), 0000:03:00.7 shares
     IOMMU group 4 with amdgpu (0000:03:00.0) under 0000:00:08.1,
     and /sys/bus/pci/devices/0000:03:00.7/iommu_group/type is
     identity. Because DMA addresses are not remapped into low IOVAs,
     dmam_alloc_coherent() can hand MP2 a physical address above 4 GiB
     (such as 0x110ff9000).

Please review v2 [1] when you have a chance, and let me know if you'd
like any additional register dumps or diagnostics from this system.

[1] https://lore.kernel.org/linux-input/20261127044717.129941-1-gururajnaik166@gmail.com/

Thanks,
Gururaj
