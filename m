Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928292;
	b=m2dwk5wUMqcVi9u/f/RenrJ0Jp6cGVFhTeZMX8PWNigXiTIgtssb7FEWWUBvqe7julF1
	 tdUUS+3IeWHBUIy/AdATK2VtPtudYNXRHavmrcAINQOAk58H6L/uj5LzWRgAs2ej15q9B
	 9IDAgLJ+ywx5LhZbevBvmnSD3b3LO3gMkSFbY2g0xTc7kA80tbFnrrlh5+twrcLNediF3
	 kE6NfJLIsqo/QXKWy1Qsj7nuqJvosRaicbDyRwXdOI4AXCLYJHtRyQ4yEVIGnX7VHZJ5j
	 cAVYLZEXJIt6IZQzSljMZFQffFY5bcGyR5uRj6vVCWJJCkrCOeB9LKL9/lKHae5QsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928292;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=QDoLKyVnKlTvxB7EGTTsDwYsZObTRnU+JxM/cMihhqI=;
	b=wiiuWIUV1Vf69ODWedBoZVAoonIA4LXTqHuz/wfl/yhm+cdpmE2ItPnETZwjMr56BqSz
	 t60Jy+FwRil5AiI7PVQ2yKZtswKNlrIUHCY3bus4XNBzZ9bbjxWzXueteueARmY4WTPsf
	 vEhXfKbe1/y314q6vf6gcjXtGBWf8pfwB1G+tCWY53RrsWEoieqFyUupyMEj44DAWA0sz
	 LVgHfUhpJfnBtKg+kH7nsA/JtfmoFswcQsDLnMDWNQMABBWBNdJ04tihq2aGJ3N+oJ+Mg
	 kLq0CVBPDv/IS5+1XFowExoqxlJtfDE/prCu5I9I6MjYRnSqoVTlPcp4A6tkBnvPfxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Q6DQjofL;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B921C606A334;
	Tue, 22 Dec 2026 08:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B921C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Q6DQjofL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=QDoLKyVnKlTvxB7EGTTsDwYsZObTRnU+JxM/cMihhqI=; b=Q6DQjofLUr/xODSrdFVmE/Qgjh
	S7dp/pLvq5SDIta94s8oP5KpgydUlgt5iZwkZYEaQYzFQm3cgHFfMpKouj//gUPrw/341J+5fMIUa
	FmuU9eel3h+oiLLWJ4utBSnaECM3Arwd39H/QCb+tGZJw0PGMbuXAoy0lMSrf/QRoPUS/pBdoK/sc
	V5HsiuoTCzs9Jw3UR0MR04SOngONl7QtNHZQiIsBPXF5XbxlRfCqzgOq8EtWcNJrILuh1Vjanesb3
	ujo0pWhuRAzA2/69YLogBJmViKWbExTST/ypG5qnrX4htzDXsGNPGW1p18yaZaUE16YLGRL0/5EH5
	0aw09Zyw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfvHK-001Nig-0B;
	Tue, 22 Dec 2026 08:31:26 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v14 0/6] HID: intel-thc-hid: intel-ipts: support THC IPTS ports
Date: Tue, 22 Dec 2026 16:31:08 +0800
Message-ID: <20261222083114.4-1-emfox@debian.org>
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

Some touch devices on the Tiger Lake, Lakefield, Alder Lake and Raptor
Lake platforms use IPTS mode: plain SPI with a private framing instead of
the HIDSPI framing intel-thc-hid uses today. This adds a backend for them
next to intel-quickspi and intel-quicki2c, on top of the same core.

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

Changes in v14:

 - Replace the recover_state bitmask with a five-state recovery work item
   state machine (NONE, QUEUED, RUNNING, STOPPING and STOPPED), including
   atomic state transitions and draining an in-flight write before
   publishing STOPPING.
 - Correct the 4/6 commit message to name thc_ipts_start() and
   thc_ipts_stop().
 - 5/6 and 6/6 carry Even Xu's Reviewed-by.

Tested on a Surface Pro 8: boot, module reload and s2idle suspend/resume.

v13: https://lore.kernel.org/linux-input/20261219112741.11-1-emfox@debian.org/


Emfox Zhou (6):
  HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
  HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework
  HID: intel-thc-hid: intel-ipts: Receive reports
  HID: intel-thc-hid: intel-ipts: Add the HID device
  HID: intel-thc-hid: intel-ipts: Handle system sleep
  HID: intel-thc-hid: intel-ipts: Document the IPTS mode

 Documentation/hid/intel-thc-hid.rst           | 172 ++++-
 drivers/hid/intel-thc-hid/Kconfig             |  13 +
 drivers/hid/intel-thc-hid/Makefile            |   5 +
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 264 ++++++++
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.h   |  10 +
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 432 +++++++++++++
 .../intel-thc-hid/intel-ipts/ipts-protocol.h  | 122 ++++
 drivers/hid/intel-thc-hid/intel-ipts/ipts.h   | 123 ++++
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 595 ++++++++++++++++++
 .../intel-thc-hid/intel-thc/intel-thc-dev.c   |  55 ++
 .../intel-thc-hid/intel-thc/intel-thc-dev.h   |   2 +
 11 files changed, 1786 insertions(+), 7 deletions(-)
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-hid.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c



This applies on top of the base below with one prerequisite series:

  [PATCH v10 0/2] HID: intel-thc-hid: PRD tables after DMA reset
  https://lore.kernel.org/linux-input/20261219032508.11-1-emfox@debian.org/

The series keeps a PRD table from overrunning after a reset. The six
patches here apply on top of it, not to the base alone: 1/6 extends the
core file that series rewrites.

base-commit: 80474561637d3ad6b9862dfadc9156614b18298c
prerequisite-patch-id: 55cfd8e375f4f7ce9a15bd704f7d7d3de615e879
prerequisite-patch-id: 78f2d27949251091ac698497668c6a5c1a46e74c
