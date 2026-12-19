Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679676;
	b=P+hosH5Y3DfhOCOgWux5UN7Cs2e+FVY0QRu1GWaojP0l28bTCKbDUoTTBwUZHay4tSgm
	 TZg4sAxqAhybfZJvoKdld6OvjGrpOA1RkIhRgCAu3lcQqSalddSJ+/pfWoG3WWmBfjW6h
	 Ns4tffl2jJz/mqDlv8XpKWkbLNPvHzXvaLUaw8YPkla5mM7aP/qVk7v8MgBbxu9yu86/T
	 YSZMtqoY5addkBSnufwo+ZBQIv+996Np68hy1M7u7j2OJfHfttvtVJq1CBWO+X26w1pzX
	 fzlR3bN54mMiiBzQ81BF00oCcDjMWy0B5QBzVgwIP2CLYng6grMNwoOndbfYXcudNqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679676;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=o4gR+TiJ4FPuIWzOFXkXtVdZzVTCgqag2LbchnkWNZk=;
	b=g8Bhw2xBd9Qrs8F4iqAiE8wrrb/XTyZNjvi9V9BZUiE9N1XVz5GY29uubV2DqOcZ3/zu
	 ZqBRD2PTNPj7xdj4cFrPzvLY6YMSEeDLW17S018Q3DjTeFp1iZubnOtfWt8Iu+j00U7zo
	 7VPlys5EhDRNxGH9lMaaUt4n9x9DkhENSiNwHVIHBYJkKnMw/y5CvYmfPnpLZdjp/qPbU
	 UwRekdHRJ3QewcFF8VGjnRMy3SUjMEF0CoN5WhMgk3o+qfOjo72GIMEFuCyEIm3NcCN9i
	 V6AvRpusTH1J3rwdmxNLGOJpIfOJI44Mf+UVbSP2vSyTNLIXxGgJuppe9yzXAiG0keA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IiEEf88Z;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BE0606A32F;
	Sat, 19 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IiEEf88Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=o4gR+TiJ4FPuIWzOFXkXtVdZzVTCgqag2LbchnkWNZk=; b=IiEEf88Zo7mqsapMHKx/wl66w5
	b4FD/hInrq88W6EQuG1BUt+bCm84R5MsbjYOaGxzc9HAciu8ZnHQuLYS9W40r+ZqfXVsih+d+etmY
	O6QHcotj1Jm52M/iGoVwrQAU1rl/nLo73SU8wJBgMEZwUdnHmTm7JTT+tkR6q8MLnlmRnRX+V0PKC
	FZh0ec8uezfRBeFGVOca+yVR3bLlElj+bpb9eTApapksa+ds4n3Vvfcyiq9wBJ6aQjRucOOX5kbPv
	fNzJ0jsJhugC96/k9qP5heP+QDwYOlGz37XjqjQd2NIwotjmjIbeEgYPwK6KU+AiBUK8N+NJGgLMb
	sfxWHQsA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xesbM-001FHE-29;
	Sat, 19 Dec 2026 11:27:49 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v13 0/6] HID: intel-thc-hid: intel-ipts: support THC IPTS ports
Date: Sat, 19 Dec 2026 19:27:35 +0800
Message-ID: <20261219112741.11-1-emfox@debian.org>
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

Changes in v13:

 - Rebased onto for-7.5/intel-thc and the DMA reset patch.
 - Addressed Even's v12 review: feature flags are now a feature_state
   enum, recovery flags are a recover_state bitmask using atomic bit
   operations, unnecessary comments were removed, and the IPTS
   documentation was updated for bring-up order, platform wording,
   overview, observed behavior, userspace flow and the input header
   address.
 - 1/6 and 2/6 carry Even Xu's Reviewed-by.

v12: https://lore.kernel.org/linux-input/cover.1796968819.git.emfox@debian.org/


Emfox Zhou (6):
  HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
  HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework
  HID: intel-thc-hid: intel-ipts: Receive reports
  HID: intel-thc-hid: intel-ipts: Add the HID device
  HID: intel-thc-hid: intel-ipts: Handle system sleep
  HID: intel-thc-hid: intel-ipts: Document the IPTS mode

 Documentation/hid/intel-thc-hid.rst           | 171 +++++-
 drivers/hid/intel-thc-hid/Kconfig             |  13 +
 drivers/hid/intel-thc-hid/Makefile            |   5 +
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.c   | 266 ++++++++
 .../hid/intel-thc-hid/intel-ipts/ipts-hid.h   |  10 +
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 428 +++++++++++++
 .../intel-thc-hid/intel-ipts/ipts-protocol.h  | 122 ++++
 drivers/hid/intel-thc-hid/intel-ipts/ipts.h   | 113 ++++
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 580 ++++++++++++++++++
 .../intel-thc-hid/intel-thc/intel-thc-dev.c   |  55 ++
 .../intel-thc-hid/intel-thc/intel-thc-dev.h   |   2 +
 11 files changed, 1758 insertions(+), 7 deletions(-)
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
