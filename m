Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933842;
	b=IlG5b/zaJwNblnGCcLqphPar6sVTflhYp5xxzh69QJFLjucTuZoZ4HY9aFPwxLd8VAzS
	 E2VR8F1/RgCDTKO2kG9qQSIOvrG6vME/qwoCB5miHnoV/7u86PzFmFWdYKEBtoCpNbGNt
	 pXX3JTV5VxN2lk6ZTcsXdrkM7czkcJEsexOrRtBCXWsoufxoCQOERMcRfm3gRRkXArQD+
	 ldWFAxEe6dYW0JolW9tuuMyrm/J4nZtHg+YBoHDPDkrlF5qNF9uglOTAKIDYY6+Q+uSFQ
	 LwAzNqmqby4A6A/kABln+kZwyOzNzzMsOXIOuz9t2yBTj3MaTMHRFIWVi0hO189Zj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/lyj4/BZU47ACip2Qo2WhvkjLhX/1LCtLhQmeH3AsmA=;
	b=mWMtchPxyJK3i7IOzmqdX6fh80ROWA5uRgVy/3ziirbN1rPWXxJm02Xta9j5hG7PJKHA
	 Yg1V4cgnCezzMmeqfoQHAxDSHXetmW7XXnARpuahN2l8aeCj6tI5JZa4hsTIiHnR5SRCS
	 QRUshyjBB0spAQTWz2MZpgKsbA/oaqezelkeffDj4NqYoidDO5o58SMeHXq75iedyqeY/
	 90QfFx3LDLWgIXgNgriVobhI2BdxBgxkZzzKy3pbwmHOu1ER1rb+ELfhc1Dyfnf9J99+w
	 FMMpYQa29ZYrnuz2z+my/YNgfXq1WKaBxhq3L6Rox8waabaWuxHpMo7f08uz2rEKzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0kj5Sdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F57606A681;
	Thu, 10 Dec 2026 20:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0kj5Sdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC90F1F00A06;
	Thu, 10 Dec 2026 20:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933842;
	bh=/lyj4/BZU47ACip2Qo2WhvkjLhX/1LCtLhQmeH3AsmA=;
	h=From:To:Cc:Subject:Date;
	b=D0kj5SddHSbkUh/sgPBpDd3asLwyHE6chNlljjljy+0QxUJPw5nPEF/rLaxjSuX4z
	 rl39SxqXAJ217ZUtgRTK38RxhRethvvMiZOB9r6HTxzj6niTMoPIwfJvqSJYQYTJS/
	 QpQk0hBRgbEmu+8e5EVFwhSYEPpncJMgt+M1IWwB9eSXKKWprZuBfGYBn/WVXpyHVy
	 n76iWr95U2Hf7l+gx4wHo+suLpeDxjlZFdDMKG3d61uRuCQNF+UPMHTlaomvEFEp3+
	 TQHkZaKnYltOW3ug6CFCQmfLU7/zv4WBl9V/xxlRpReznT3zuU1EF0JfZPFgrqS/GC
	 AtBye6Ph2uU0g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	bpf@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>,
	=?UTF-8?q?Beno=C3=AEt=20Sevens?= <bsevens@google.com>,
	=?UTF-8?q?Filipe=20La=C3=ADns?= <lains@riseup.net>,
	"He, Bo" <bo.he@intel.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	"Zhang, Jun" <jun.zhang@intel.com>,
	vojtech@ucw.cz,
	Andreas Gal <gal@cs.uni-magdeburg.de>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bastien Nocera <hadess@hadess.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Charles Wang <charles.goodix@gmail.com>,
	Dexuan Cui <decui@microsoft.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Jiangshan Yi <yijiangshan@kylinos.cn>,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	Lopez Casado <nlopezcasad@logitech.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Michael Haboustak <mike-@cinci.rr.com>,
	Ping Cheng <ping.cheng@wacom.com>,
	Rishi Gupta <gupt21@gmail.com>,
	Roderick Colenbrander <roderick.colenbrander@sony.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Stefan Achatz <erazor_de@users.sourceforge.net>,
	Vojtech Pavlik <vojtech@suse.cz>,
	Wei Liu <wei.liu@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>
Subject: [RESEND v2 00/10] HID: Fix race conditions, UAFs, and bounds bugs
Date: Thu, 10 Dec 2026 20:16:11 +0000
Message-ID: <20261210201714.3623433-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Resending v2 after two weeks on the list, rebased cleanly onto
linux-next with all previously collected Reviewed-by and Tested-by tags
preserved.

Cc: "Barnabás Pőcze" <pobrn@protonmail.com>
Cc: "Benoît Sevens" <bsevens@google.com>
Cc: "Filipe Laíns" <lains@riseup.net>
Cc: "He, Bo" <bo.he@intel.com>
Cc: "K. Y. Srinivasan" <kys@microsoft.com>
Cc: "Zhang, Jun" <jun.zhang@intel.com>
Cc: <vojtech@ucw.cz>
Cc: Andreas Gal <gal@cs.uni-magdeburg.de>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Bastien Nocera <hadess@hadess.net>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: bpf@vger.kernel.org
Cc: Charles Wang <charles.goodix@gmail.com>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Jason Gerecke <jason.gerecke@wacom.com>
Cc: Jiangshan Yi <yijiangshan@kylinos.cn>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: linux-hyperv@vger.kernel.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-iio@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: Lopez Casado <nlopezcasad@logitech.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>
Cc: Michael Haboustak <mike-@cinci.rr.com>
Cc: Ping Cheng <ping.cheng@wacom.com>
Cc: Rishi Gupta <gupt21@gmail.com>
Cc: Roderick Colenbrander <roderick.colenbrander@sony.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Stefan Achatz <erazor_de@users.sourceforge.net>
Cc: Vojtech Pavlik <vojtech@suse.cz>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Zhang Lixu <lixu.zhang@intel.com>

Lee Jones (10):
  HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()
  HID: mcp2221: Synchronise rxbuf access against raw_event callback
  HID: logitech-hidpp: Synchronise send_receive_buf against raw events
  HID: sensor-hub: Serialise synchronous read teardown under data->lock
  HID: roccat: pyra: Resolve USB device from parent in actual_profile
  HID: hyperv: Validate VMBus packet and payload bounds on receive
  HID: hid-goodix-spi: Validate package sizes in goodix_hid_irq()
  HID: wacom: Stop HID hardware before releasing resources on mode
    change
  HID: debug: Hold driver_input_lock while dumping raw report descriptor
  HID: playstation: Cancel DualSense output worker on create failure

 drivers/hid/hid-core.c           | 16 ++++++---
 drivers/hid/hid-debug.c          | 12 ++++---
 drivers/hid/hid-goodix-spi.c     | 34 +++++++++++++------
 drivers/hid/hid-hyperv.c         | 12 +++++++
 drivers/hid/hid-logitech-hidpp.c | 58 +++++++++++++++++++++-----------
 drivers/hid/hid-mcp2221.c        | 47 ++++++++++++++------------
 drivers/hid/hid-playstation.c    |  1 +
 drivers/hid/hid-roccat-pyra.c    |  9 +++--
 drivers/hid/hid-sensor-hub.c     | 29 ++++++++++++----
 drivers/hid/wacom_sys.c          |  4 +--
 10 files changed, 150 insertions(+), 72 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

