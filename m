Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980691;
	b=isLVvpev+47ukydLA6l8VwvO0sl86hM9QMrK8zQBNgFD84/+taj4wujNrgsAImQ9Yqq1
	 VJFPy7RDyAdZBy8UH4eQK5KqEaPJOK8+XJarSGTPdQ3lIpmf7hX27oGG6Hx+NO6WNCM4d
	 Xg96bHUAotLll/RXYEwTRX5/UDjF9JAvOXxi+MElDyYXNtuF1bFiviKQOnlczmu7Rznbd
	 L7m2RYO45e0yMC56If1dbErbu+/ufTsjbzgmoiUiGPMmF9M+3Sp4u5BoX5tJ+kMgrCtzr
	 YmgcZZgFU9OASfu68PRy3f3RRNKU+/R0ov+osOARH08VMFwwQlIbBnB8BB7NcGbmuug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=OEsDx4sFMN4CbQzC3VNdBOjtFWA4NcHvImdPqjPDrjQ=;
	b=qZEytIN9xNwNS8N/1JsuY2j3gfIZqaS/o1MYmnVDsz61RQ/XXgT7mdytuF5OB6uvwK4E
	 pqLadVny+7tOK6BGyTiHuoHU6ZNydwHqNmpiZPlqnPzwz0MO8huLQC+WBfV/f3q5xmIvY
	 anRyTRj3yEGdKJBJ1qbkbJySeVat8b8nCWPfLpa2pf2bPBgUUZgEGjBOmY95nbjyUv9qF
	 2SFmV78xaT1kEJLTYvZxU3hqHxpZhR0GKqdCQGfgSCOk9L2eGrJuIAU2Z6dlId1FNl14v
	 VQGJ0hD/g4Uxg2lfhNaSFpMzlXPb9FIaC5BQHvPMhfh7xtaDXguqT9+LkAqFg874JaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=QhUBUpRD;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BE2606A681;
	Fri, 11 Dec 2026 09:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BE2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=QhUBUpRD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=OEsDx4sFMN4CbQzC3VNdBOjtFWA4NcHvImdPqjPDrjQ=; b=QhUBUpRDc5PX1q0NScCUQETcSQ
	ohP1wVK+GBTOxod3jbW2EL4Vr9xah5XGgpRa5Fr4YWNTFCcO775tWY3i92lU5AapHWNG7ELAGrNOz
	hQwihbhA9sRF4uOG3EvrVCtdt7MZh+u6zDcOxPh8EN4G7MMCu8FS1jWiQbfhuR/ab6miN6dR55714
	Zxa/+G7avPNB4A64q6dBRUASEYb4uuFglBm50ngBSHTzCxkKd0VQMSkDk8xQ4DXL9agQiVM8TDZ7Y
	sRiGoReuyYy4VlUe/VczKpdMSeh4kQkwjBed9UGcMedInkHrcReGyufv6QZLBDNhBbqwZn2/UtTCT
	TC/LC3GA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwlR-001DBY-34;
	Fri, 11 Dec 2026 09:18:06 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 6/6] HID: intel-thc-hid: intel-ipts: Document the IPTS mode
Date: Fri, 11 Dec 2026 17:17:12 +0800
Message-ID: <20261211091726.724817-6-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796968819.git.emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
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
 Documentation/hid/intel-thc-hid.rst | 146 +++++++++++++++++++++++++++-
 1 file changed, 145 insertions(+), 1 deletion(-)

diff --git a/Documentation/hid/intel-thc-hid.rst b/Documentation/hid/intel-thc-hid.rst
index 8b378c57b..44090aabf 100644
--- a/Documentation/hid/intel-thc-hid.rst
+++ b/Documentation/hid/intel-thc-hid.rst
@@ -590,7 +590,151 @@ To debug THC, event tracing mechanism is used. To enable debug logs::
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
+``intel-ipts`` module handles ports in that mode, which is what Tiger Lake,
+Lakefield, Alder Lake and Raptor Lake hardware use.
+
+This section describes how the driver uses those ports. It is not a
+specification: everything below comes from observing the controller and is
+limited to what this driver relies on.
+
+7.1 Configuration Block
+-----------------------
+
+At SPI address 0 the controller exposes a 64 byte block. The driver reads it
+over the PIO path after releasing the controller from reset, and retries
+until the tag ``$TIC`` (``0x43495424``) appears, because the block is only
+partially filled while the controller is still starting.
+
+Two steps come before that read: the DMA engines are unconfigured first, so
+engines the firmware left armed do not keep writing through the PRD base it
+had mapped, and the interrupt trigger is switched to edge, without which the
+first read is unreliable.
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
+Bulk transfers go through address ``0x1000`` of the controller, not through
+address 0. The DMA engines have to be pointed there explicitly, otherwise
+they write into the configuration block and the controller drops the frames
+without reporting an error. The input header address is zero: that is where
+the controller writes the interrupt cause word, at the start of the
+configuration block.
+
+7.4 Enabling and Flow Control
+-----------------------------
+
+The port has to be released from quiesce before the driver enables the
+touch engine: quiescing holds back the device interrupt and the data path,
+not the configuration access, which is why the block above is read while the
+port is still quiesced. The interrupt configuration programs the interrupt
+type field in the device to the invalid value, and starting the receive
+engine then replaces that field with the type it expects, so the two have to
+happen in that order.
+
+The controller starts streaming once user space asks for it, through a set
+feature request on report 5. The driver does not do that on its own; the
+daemon that opens hidraw sends it.
+
+7.5 What Is Left to User Space
+------------------------------
+
+The reports carry heatmap data, and turning that into contacts is a
+substantial image-processing job that already exists in user space. The
+driver therefore stops at the HID layer: the report descriptor comes from
+the controller and is not written by the driver, the report stream is
+available through hidraw, and ``iptsd`` decodes it into input events.
+
+System sleep only stops the port and starts it again, so the HID device and
+its hidraw node stay: a daemon keeps its file descriptor across suspend, but
+the controller forgets the streaming mode it was asked for, so the daemon has
+to ask for it again after resume.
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
+the bulk data window, switch the interrupt trigger to edge, start with the
+slow SPI timing, pulse the controller reset, read the configuration block,
+apply the timing it reports, enable the touch engine, configure the DMA
+engines and enable the interrupt. Quiescing gates the whole data path, not only the interrupt, so
+the port stays quiesced until the block has been read and the timing
+applied.
+
+The frame buffers are sized from the configuration block and allocated once,
+so a start after a resume reuses them instead of allocating again; a start
+that reports larger sizes, which is not expected, replaces them. The HID
+device is registered once too, from probe and after the port is up, because
+the descriptor handshake runs over the DMA engines; system sleep only stops
+the port, so the device and its hidraw node survive.
+
+A transfer error is recovered from a work item and not from the threaded
+handler: resetting the receive engine takes the bus lock, which the write
+path holds while it waits for the completion the handler delivers.  The
+work item masks the port before it touches the engine.
+
+The report descriptor and each feature report are asked for over the
+transport and arrive as frames of their own. One request is kept on the
+wire at a time; a request that times out shuts the feature channel until
+the port is restarted, because nothing on the wire tells a late answer
+from the next one's.
+
+8. Reference
 ============
 - HIDSPI: https://download.microsoft.com/download/c/a/0/ca07aef3-3e10-4022-b1e9-c98cea99465d/HidSpiProtocolSpec.pdf
 - HIDI2C: https://download.microsoft.com/download/7/d/d/7dd44bb7-2a7a-4505-ac1c-7227d3d96d5b/hid-over-i2c-protocol-spec-v1-0.docx
