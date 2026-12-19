Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679719;
	b=CSRDh/1xkixQNFQy0eTntmaZbpiCRl/m4HITfpUTzhILX1/kX93xrZgtNIIYg98sV8xK
	 N85fstT3pvNLhLMxme4v6XbP0pl3J8WtbWb0Z4xHM+08oAk/bISBFiFDZ18cqMl9rMnZs
	 1qwGqiR61FQyqJECLGs0st/ATeopQCCmtCqo5JFd2lN7qg4s+8UJSzxPHbbBZzlXjmkbm
	 J19clZt8tbpKc90YEQ4nU+ZsPo1nhGlhPcDyCxMx3Q+nyWzcytksrlOM25sz3/myv9psy
	 PwM6EQavaaIihjuFBy/HYY0sgn4VYBFlyR/S8VN6pd6tNmv2fLDYxIQ5KXyJEhKQqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679719;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=XS+S6Eqmbu2HyLp1Kqqv2mObUyFVm6LwCLFMS5OpU8k=;
	b=Q4Iep2oft75KdS7Qv5gDGp8s9F2cdrBRl6DhFwiJQZx1xU+d+ltSCpjGXRu9HV36re4K
	 Jb9ozHgDGnP71oNZI/OyH0gGR3KCpWgYJCN1O2wCbU4wWE2nGFGVrl7i3y+ZFAtfdY+u0
	 kSL/c0BVLBQ62ElLRyxqimfJXyJBA8BhIO5hHpJPVAkFiyzJVXYbGWJyGj3ZHg2X1NGaH
	 FWnFIHFoetaxw92uVGo7YrK/jyQPPpRhG4A+t1UwTTmhfSgwT66q6hYlHP8Frs7m8/oAw
	 XQ6HdiJB7pButemMsOGVqoEbMgEXgqp9EBLFxw11xGptxNutV/WMF81YVu0Ek5BNvZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TY4DdaPV;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD3D606A333;
	Sat, 19 Dec 2026 11:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD3D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TY4DdaPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=XS+S6Eqmbu2HyLp1Kqqv2mObUyFVm6LwCLFMS5OpU8k=; b=TY4DdaPVvvFfC80ZPE1Aw657rg
	krzYTcSoRmF8164nwNA75DTnmfwJ4KGrIteLP52LsSCeNz4J1Vwdx1OneiEUWJXzWgolLa1B8Fljh
	vwLL5RJOpl1ZBSAy3zyOC02e8uVuY5qFav5lbcm3zem7JPkkUKWLu0/5IloJJduGTLyayAucFWzBE
	8nu8u4EcyndlBRmmcOtr98bQsDi26A0vVJvY9Vy7RIrX4XT255U938H3twSXsRio5g/d8OQ2zfwLu
	/TiUb/IJ3g0DccSFdCsjiz422T0MGCn1TdCkEiORcNWzPFM5xa6mAiE8n7Me9RbHrMFX1BahTTjIO
	jVMFfqng==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xesc5-001FID-2Q;
	Sat, 19 Dec 2026 11:28:34 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v13 6/6] HID: intel-thc-hid: intel-ipts: Document the IPTS mode
Date: Sat, 19 Dec 2026 19:27:41 +0800
Message-ID: <20261219112741.11-7-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219112741.11-1-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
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

Document the IPTS mode: configuration block, frame layout, data window,
enabling order and driver structure.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/hid/intel-thc-hid.rst | 172 ++++++++++++++++++++++++++--
 1 file changed, 165 insertions(+), 7 deletions(-)

diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/intel-thc-hid.rst
index 8b378c57b5..5805bab135 100644
--- a/Documentation/hid/intel-thc-hid.rst
+++ b/Documentation/hid/intel-thc-hid.rst
@@ -29,7 +29,7 @@ signals directly.
 -------------------------------
 
 Below diagram illustrates the high-level architecture of THC software/hardware stack, which is fully
-capable of supporting HIDSPI/HIDI2C protocol in Linux OS.
+capable of supporting the HIDSPI, HIDI2C and IPTS protocols in Linux OS.
 
 ::
 
@@ -44,7 +44,7 @@ capable of supporting HIDSPI/HIDI2C protocol in Linux OS.
  |      |             HID Core              |   |
  |      +-----------------------------------+   |
  |      +-----------------------------------+   |
- |      |    THC QuickSPI/QuickI2C Driver   |   |
+ |      | THC QuickSPI/QuickI2C/IPTS Driver |   |
  |      +-----------------------------------+   |
  |      +-----------------------------------+   |
  |      |      THC Hardware Driver          |   |
@@ -72,11 +72,15 @@ reports over the SPI/I2C bus to the THC Controller on the host.
 THC Host Controller, which is a PCI device HBA (host bus adapter), integrated into the PCH, that
 serves as a bridge between the Touch ICs and the host.
 
-THC Hardware Driver, provides THC hardware operation APIs for above QuickSPI/QuickI2C driver, it
-accesses THC MMIO registers to configure and control THC hardware.
+THC Hardware Driver, provides THC hardware operation APIs for the above
+QuickSPI/QuickI2C/IPTS drivers, it accesses THC MMIO registers to configure and
+control THC hardware.
 
-THC QuickSPI/QuickI2C driver, also as known as HIDSPI/HIDI2C driver, is registered as a HID
-low-level driver that manages the THC Controller and implements HIDSPI/HIDI2C protocol.
+THC QuickSPI/QuickI2C driver, also known as the HIDSPI/HIDI2C driver, is
+registered as a HID low-level driver that manages the THC Controller and
+implements the HIDSPI/HIDI2C protocol.  The THC IPTS driver is another HID
+low-level driver for ports in IPTS mode; it uses the same THC hardware driver
+but the private IPTS framing described in section 7.
 
 
 1.2 THC hardware diagram
@@ -590,7 +594,161 @@ To debug THC, event tracing mechanism is used. To enable debug logs::
   echo 1 > /sys/kernel/debug/tracing/events/intel_thc/enable
   cat /sys/kernel/debug/tracing/trace
 
-7. Reference
+7. IPTS Mode
+============
+
+THC also supports IPTS mode, the private Intel Precise Touch and Stylus
+protocol. The port drives the touch controller over plain SPI and moves the
+data through the same DMA engines, but the framing is private and the
+parameters come from the controller itself instead of ACPI. The
+``intel-ipts`` module handles ports in that mode.  This mode is used by
+certain touch devices on Tiger Lake, Lakefield, Alder Lake and Raptor Lake
+platforms.
+
+This section describes how the driver uses those ports. It is not a
+specification: everything below comes from observing the controller and is
+limited to what this driver relies on.
+
+7.1 Configuration Block
+-----------------------
+
+The touch controller exposes a 64 byte block at address 0 in its address
+space. The driver reads it over the PIO path after releasing the controller
+from reset, and retries until the tag ``$TIC`` (``0x43495424``) appears,
+because the block is only partially filled while the controller is still
+starting.
+
+Among the setup steps before that read, the driver stops and releases stale
+DMA tables, so engines the firmware left armed do not keep writing through
+the PRD base it had mapped, and switches the interrupt trigger to edge;
+without the latter the first configuration read is unreliable.
+
+Fields the driver uses:
+
+======  ==========================================================
+Offset  Meaning
+======  ==========================================================
+0x08    buffer sizes, ``(size / 64) - 1``; Rx bits 13:0, Tx 23:14
+0x0c    touch engine control: enable BIT(0), HID reports BIT(2),
+        power state GENMASK(5, 3)
+0x14    controller tag, ``$TIC``
+0x18    SPI timing: clock divisor GENMASK(3, 1), divide-by-8 and
+        dual/quad bits
+0x1c    vendor and product ID reported to HID
+0x20    product revision
+======  ==========================================================
+
+The driver enables the touch engine with reports and full power, and clears
+it again when the port is shut down.
+
+The offsets above, the frame codes and the header sizes below are compiled
+into ``ipts-protocol.h``; a ``static_assert()`` on the offsets the driver
+reads makes a mismatch a build failure rather than a quiet misread.
+
+7.2 Frames
+----------
+
+Both directions carry a code and a length in front of the payload. Frames
+from the controller use a 64 byte header, frames to it an 8 byte header, and
+only the latter has the payload padded to a four byte boundary.
+
+==== ========================== =======================
+Code Received from controller   Sent to controller
+==== ========================== =======================
+3    input report               set feature
+4    feature report             get feature
+5    report descriptor          output report
+7    reset request              get report descriptor
+==== ========================== =======================
+
+A report descriptor comes back with eight bytes of preamble that the driver
+skips.
+
+7.3 Data Window
+---------------
+
+Bulk transfers use the touch controller's data window at address ``0x1000``,
+not address 0.  The driver points the DMA engines there explicitly.  On tested
+controllers, leaving the engines pointed at address 0 makes them write into
+the configuration block and the touch controller drops the frames without
+reporting an error.
+
+The input header address is set to zero.  This value is written to the THC's
+``DEV_INT_CAUSE_ADDR`` register and identifies address 0 in the touch
+controller's address space, at the start of the configuration block, where the
+touch controller writes the interrupt cause word.  It is not the bulk data
+window at ``0x1000``.
+
+7.4 Enabling and Flow Control
+-----------------------------
+
+The driver releases the port from quiesce after it has read the configuration
+block and applied the timing, and before it enables the touch engine.  On
+tested controllers, quiescing holds back the device interrupt and the data
+path but not configuration access, which is why the block is read while the
+port is still quiesced.  The driver then enables the touch engine, configures
+and arms the DMA engines, and enables the port interrupt.
+
+The interrupt configuration programs THC's device-interrupt type field to
+the invalid value, and starting RXDMA2 then replaces that field with the type
+it expects.  The driver follows this order on tested controllers.
+
+The touch controller starts streaming after user space sends a set feature
+request for feature report ID 5 (frame code 3).  ``iptsd`` sends this request;
+a generic hidraw user that only opens the node does not necessarily do so.
+
+7.5 What Is Left to User Space
+------------------------------
+
+On tested devices the reports carry heatmap data, and turning that into
+contacts is a substantial image-processing job that already exists in user
+space.  The
+driver therefore stops at the HID layer: the report descriptor comes from the
+touch controller and is not written by the driver, the report stream is
+available through hidraw, and ``iptsd`` decodes it into input events.
+
+System sleep stops and restarts only the port.  The HID device and its hidraw
+node stay, so a daemon keeps its file descriptor across suspend.  On tested
+controllers the streaming mode is not retained across resume, so ``iptsd``
+has to send the set feature request for feature report ID 5 again after
+resume.
+
+7.6 Driver Structure
+--------------------
+
+The driver is split the way the HIDSPI and HIDI2C backends are:
+``ipts-protocol.c`` owns the protocol, which is the configuration block,
+the SPI timing and the frames, including the frames that carry the report
+descriptor and the feature reports; ``pci-ipts.c`` is the device side, with
+the PCI glue, the DMA engines, the interrupt, the work item that recovers
+from a transfer error and the frame buffers; ``ipts-hid.c`` owns the HID
+device and the callbacks that ask for the descriptor and the features.
+
+Bring-up is one sequence: quiesce the data path, select the port, program
+the bulk data window, stop and release stale DMA tables, start with the slow
+SPI timing, switch the interrupt trigger to edge, pulse the controller reset,
+read the configuration block, apply the timing it reports, release the port
+from quiesce, enable the touch engine, configure THC's device-interrupt type,
+configure and arm the DMA engines, and enable the interrupt.
+
+The frame buffers are sized from the configuration block and allocated once,
+so a start after a resume reuses them instead of allocating again; a start
+that reports larger sizes, which is not expected, replaces them.  The HID
+device is registered once, from probe and after the port is up, because the
+descriptor handshake runs over the DMA engines.
+
+A transfer error is recovered from a work item and not from the threaded
+handler: resetting the receive engine takes the bus lock, which the write
+path holds while it waits for the completion the handler delivers.  The
+work item masks the port before it touches the engine.
+
+The report descriptor and each feature report are asked for over the
+transport and arrive as frames of their own.  Only one feature request is
+outstanding at a time; a feature request that times out shuts the feature
+channel until the port is restarted, because nothing on the wire tells a late
+answer from the next one's.
+
+8. Reference
 ============
 - HIDSPI: https://download.microsoft.com/download/c/a/0/ca07aef3-3e10-4022-b1e9-c98cea99465d/HidSpiProtocolSpec.pdf
 - HIDI2C: https://download.microsoft.com/download/7/d/d/7dd44bb7-2a7a-4505-ac1c-7227d3d96d5b/hid-over-i2c-protocol-spec-v1-0.docx
