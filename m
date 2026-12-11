Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980653;
	b=vZaCttAaKTx2wu8DeGZN49HZbqk/+l6Y3QAxUbUqochDf2JMH9d9w7d9G1gJg1shNiWV
	 gwRdxJCjoRXfuH0CrjdeycojSISpHlk1TLt/WtPxWBWJUPiW/HFyiUtVvYgChoTzx/J8R
	 2QZ/idiIyeOXno2rihoDwFL0bZGA4nMjV7ntTelcTusr7iRgQTSsjovNy9SDDB0SXNGnK
	 re4DJ6VxPLJeypyM2SLULVMkaj2XK2iuzdXowsiXr5JGoDWS0YkbSen32e5tBSVK7DdRl
	 LmlpnYTqCGSArgiRDqI7d9f0Z2p87Ujs5FyU4rJhGl+0rgPqPYfaDyyEK+mZ7JnCFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980653;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=p4+JapIEVLM/192DANkrKkLUwz85yGOI1LtuO4CU+LQ=;
	b=q6PC4/GWfQBwXxBL7/hHURCdz6lJ5b5xEL3WZjJvSZ3dKKb4D0OI/Cq3fUOji6cRc29y
	 ZH/3HPeLigL1vkjNGxkM4DtopiiF1HRWOrmozfl5QMTNCvCtIKDw4v2h7j2gOx0MWDl95
	 2wcuXR3/Spep2hDuHpp93LPW92/dTNFrCg9a4tOZbqc4WWm3fIzeofoM8fmjCKe/lXdPH
	 UnFpY55+CJc9VOIEIS4EPrCn1T+TpEhCJ20I95+oPxn1syIkEaLAM/wQYLmazsI8k/yD9
	 +eKI+mFp0YkKO9j5noTqunJpYLWrV3BkoXTutqULB8PbvLx0jFbpLx4QT19VhGoTSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WKXfmETS;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29E2606A31A;
	Fri, 11 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WKXfmETS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=p4+JapIEVLM/192DANkrKkLUwz85yGOI1LtuO4CU+LQ=; b=WKXfmETSkQ5ilzx5SQXSLN1Xub
	Vjjx7gF5LFtORuEvVsZF4gZzu8XrbL5cUg6QT/L/a/FkqKuzSIrvrxOzyc7scD0rhAwVkqVcO/ngo
	v2Hcor34RTQSg8mhgtg+0AN/+zfm/crH7kcUV1agwe0vQ+r7Rnd+9Zw7w2OW/uTLO6vJ8SvDJSgup
	qmOy26TUfZPH6HlyP9keefnTSA+J3zvtufOXSDUeWQGa7BFPctT8nPjjzS8CcXXBc246zrqc3u3C7
	rCgMo6QrxU8Tdl83T6dMjUMYcGOXOQQQKpUrU1yUIY56tb1asbkq9qwHcJzdmaV2GWkF0+dZHaQ5j
	w67w1NYQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwkn-001DAU-1X;
	Fri, 11 Dec 2026 09:17:26 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 0/6] HID: intel-thc-hid: intel-ipts: support THC IPTS ports
Date: Fri, 11 Dec 2026 17:17:06 +0800
Message-ID: <cover.1796968819.git.emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

The THC ports on Tiger Lake, Lakefield, Alder Lake and Raptor Lake can
run in IPTS mode: plain SPI with a private framing instead of the HIDSPI
framing intel-thc-hid uses today. This adds a backend for them next to
intel-quickspi and intel-quicki2c, on top of the same core.

 1/6: add the two core APIs IPTS mode needs
 2/6: add the IPTS driver framework and bring the port up
 3/6: receive reports
 4/6: add the HID device
 5/6: handle system sleep
 6/6: document the IPTS mode

The hardware facts this driver relies on - port IDs, the configuration
block layout, frame codes and header sizes - were confirmed on a Surface
Pro 8 with a 045e:0c37 controller.

---

Changes in v12:

 - 1/6 is titled "Add two APIs for IPTS mode" now; both functions carry
   full kernel-doc, and the reset function documents the 1 ms release delay
   and the context of the call.
   The APIs follow the naming suggestion from the v10 review:
   thc_supported() for the THC port capability, thc_tic_reset() for the
   touch IC reset, and the IPTS entry points drop the redundant "port"
   (thc_ipts_start() and thc_ipts_stop()).
 - The messages of 2/6 and 4/6 are rewritten to cover why, what and
   impact, and the two function comments Even flagged are now full
   kernel-doc.
 - ipts.h is split: it keeps the PCI IDs and the device state,
   ipts-protocol.h takes the configuration block, the frames and the SPI
   settings, and ipts-hid.h the HID interface. The documentation follows.
 - The frame buffers are allocated once, with kmalloc, from the
   configuration block read during bring-up, and freed in remove(); the
   resize path is gone, so a start after a resume reuses them. A start that
   reports larger sizes, which is not expected, replaces them.
 - The device side moves out of ipts-protocol.c into pci-ipts.c: the DMA
   engines, the interrupt handlers, the recovery work item, the ring
   read and the buffers. ipts-protocol.c keeps the protocol.
 - The HID device is registered once, from probe and after the port is
   up, and destroyed in remove(). port_start() and port_stop() no longer
   add and remove it, so it is not torn down across system sleep and the
   hidraw node survives.
 - Declarations are sorted longest first, and comments that fit on one line
   are kept to one line.
 - A start that fails before the controller is taken out of reset no longer
   quiesces or resets it; one that fails later still parks it in reset. A
   recovery work item that finds a teardown in progress leaves the engine
   alone.
 - The interrupt tail no longer reopens the line while a reset is queued:
   only a write waiting for its completion keeps it open, and the hardirq
   masks the line and reports it handled while a reset runs, so an overrun
   can neither spin the IRQ thread nor trip the spurious interrupt
   detector.

v11: https://lore.kernel.org/linux-input/cover.1796215044.git.emfox@debian.org/
v10: https://lore.kernel.org/linux-input/cover.1795794049.git.emfox@debian.org/

Emfox Zhou (6):
  HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
  HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework
  HID: intel-thc-hid: intel-ipts: Receive reports
  HID: intel-thc-hid: intel-ipts: Add the HID device
  HID: intel-thc-hid: intel-ipts: Handle system sleep
  HID: intel-thc-hid: intel-ipts: Document the IPTS mode

 Documentation/hid/intel-thc-hid.rst           | 146 ++++-
 drivers/hid/intel-thc-hid/Kconfig             |  13 +
 drivers/hid/intel-thc-hid/Makefile            |   5 +
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 287 +++++++++
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.h   |  10 +
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 435 +++++++++++++
 .../intel-thc-hid/intel-ipts/ipts-protocol.h  | 122 ++++
 drivers/hid/intel-thc-hid/intel-ipts/ipts.h   | 108 ++++
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 577 ++++++++++++++++++
 .../intel-thc-hid/intel-thc/intel-thc-dev.c   |  55 ++
 .../intel-thc-hid/intel-thc/intel-thc-dev.h   |   2 +
 11 files changed, 1762 insertions(+), 1 deletion(-)
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

This applies on top of the base below with three prerequisites, in this
order:

  [PATCH v3 0/5] HID: intel-thc-hid: intel-thc: DMA lifetime fixes
  https://lore.kernel.org/linux-input/cover.1795791500.git.emfox@debian.org/

  [PATCH v8] HID: intel-thc-hid: intel-thc: restore PRD table capacity
  https://lore.kernel.org/linux-input/20261127234500.424242-1-emfox@debian.org/

  [PATCH] HID: intel-thc-hid: intel-thc: raw spinlocks for registers
  https://lore.kernel.org/linux-input/20261119091311.471920-1-emfox@debian.org/

The first gives the DMA engines a lifetime, the second keeps a PRD table
from overrunning after a reset, and the last makes the port regmap safe to
write from the hardirq handler under PREEMPT_RT. The receive path relies on
the first two, and the hardirq handler on the last.

The base-commit below is the tree those prerequisites apply to. The six
patches here apply on top of them, not to the base alone: 1/6 extends the
core file the first series rewrites.

base-commit: 4f048c56c2697000105a75c28b918ae76f11fcef
prerequisite-patch-id: 1921888f4500ace81255e73142f40b89e4a75fd2
prerequisite-patch-id: e87bd84cb62f9d122e80b0636ec02103ee4eef96
prerequisite-patch-id: 682e6eeea6eb7792c7b2f00b14226cb9a3d1c56c
prerequisite-patch-id: efd51e0ca2778c5028ba030ddfaee6da5a82622d
prerequisite-patch-id: 1fa0e32622986734adb7ce7040400f169bc26f2b
prerequisite-patch-id: 06a128cb2c3db1f80116b314d11d69cda0d4dce0
prerequisite-patch-id: 43d98d6a21a1de0fe554e408e6657f6d90f0fcb7
