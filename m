Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181759;
	b=yzHPdPzSB42/tAPjkMN6mZDYwrfdmZyoArHt3rk3aahZ5fv5rSvvk2M8qfu7av8P2ZpY
	 6bPSn7sV4gv/0WxnHU1BjDWeyr3zweMc8jFKUZfdLc8D9sV+EDhsxSW1LR/cq+fhoFwRV
	 WsyH1dSmtWK7pR3q0D5f7lxbOiBnHNU7VHFxdubdCyeo1QN0gDeuD7V37uDo2StH+Tzzx
	 VsD3VlpB6AiYHeKNnIPbEx9Q9zw0vtUt7VG9vdfACO3Z9CJ/uPk/8S5iQEOUdVKpLQv1o
	 CWjdVxzdCHYmLrEtqSSYkt1/qeKqRPDYTFu+FV6k2AnLQvAX5eo3B/UivbmSCV4HnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3dBhXQ3wHNCNEa/hQ39e6KhG56gp3vdYHWBm6e7b8ok=;
	b=hczFCumWZp8r6A2kl3q/WyEJVHQhbONHPdiUdBHmoTOYzxu+UJljzy6MQ4D9XXsBCaw7
	 L9UEXxzBpPOfSiJ3xzmXKoiBeMcmmJ5ZevXUYxM/PtHMZX0OXJ5/OXzYfp0QhS0amlemD
	 304FpTBd6VE2vkHgeYTnXcy007tRTvSA/r3KZZtGExHjNt1yVqXAW2+LY1gXkOAmfhESv
	 p/F0DY5lxSb/ZY0ngDggaNLo1eCg0r2eNM3zuY9HdMH14LYdpm8bs8pfKFABze20xR3ir
	 nkb+QXjwIcYXY/Vq4jE+7ZNUR0e+g1QjhPvm3BUZ5qMo9VhpbW4Tw8rkgb/Kmy4pzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m34o0k6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D56606A31D;
	Sun, 13 Dec 2026 17:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m34o0k6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB3D1F00936;
	Sun, 13 Dec 2026 17:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181758;
	bh=3dBhXQ3wHNCNEa/hQ39e6KhG56gp3vdYHWBm6e7b8ok=;
	h=From:To:Cc:Subject:Date;
	b=m34o0k6i+uzrjTNAilBQTGnkrWQDffiMe4I13KmfpGkzAPXMV0r1YJEgyznzvOVb5
	 k1WRBPxa5AP6TMvOhLIBQE0wAYqsIB1TAwUWCsIZQPOb/8C5kDYCEkQwl7eSBwJpVB
	 V0R+yzjvII2EPAHCd/jcC/pzSy+kQz9ae9BAW2gcVQS8VNlQ1Z1LZgFlyz4ANRO+bl
	 Chp+q72cHNYXhqAUTri4nvSmRZ6W4O7OTzIqJMYY6UZVo2i69mA/7kKDXUp+D6KVgn
	 nk2t7FfayJglIZmegVOQGkMRHWjAkz+ZqBZUqfQA9IaCov80+n7FsgMk4+ZBMId7s6
	 CroHyFYWgHDjw==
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
	Andreas Gal <gal@cs.uni-magdeburg.de>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bastien Nocera <hadess@hadess.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Charles Wang <charles.goodix@gmail.com>,
	Dexuan Cui <decui@microsoft.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Jiangshan Yi <yijiangshan@kylinos.cn>,
	Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Lopez Casado <nlopezcasad@logitech.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	message to <vojtech@ucw.cz>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Michael Haboustak <mike-@cinci.rr.com>,
	Pan Chuang <panchuang@vivo.com>,
	Rishi Gupta <gupt21@gmail.com>,
	Roderick Colenbrander <roderick.colenbrander@sony.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Stefan Achatz <erazor_de@users.sourceforge.net>,
	Vojtech Pavlik <vojtech@suse.cz>,
	Wei Liu <wei.liu@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>
Subject: [PATCH v3 0/9] HID: Fix locking, lifetime, and packet validation bugs
Date: Sun, 13 Dec 2026 17:08:08 +0000
Message-ID: <20261213170910.3500930-1-lee@kernel.org>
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

This series addresses nine Critical and High severity reports across HID
core and HID drivers, rebased onto linux-next.  The fixes cover
driver_input_lock protection in hid_check_keys_pressed() and
HID_KEYS_PRESSED cleanup in usbhid, rxbuf/raw_event synchronisation in
mcp2221 and logitech-hidpp, synchronous read teardown in hid-sensor-hub,
USB device resolution in roccat-pyra, VMBus packet bounds validation in
hid-hyperv, SPI package size validation in hid-goodix-spi, raw report
descriptor locking in hid-debug, and DualSense output worker teardown in
hid-playstation.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop hid-wacom mode-change patch (requires deeper locking rework to
   avoid racing hidraw_disconnect() without driver_input_lock)
 - hid-core (patch 1): return -EBUSY on down_trylock() contention, leave
   HID_KEYS_PRESSED unchanged on -EBUSY in hid_irq_in(), and clear
   HID_KEYS_PRESSED on usbhid_close() / usbhid_stop()
 - hid-hyperv (patch 6): log rate-limited errors (pr_err_ratelimited())
   when packet or report bounds checks fail per Michael Kelley (smoke
   tested on Hyper-V); drop Hamza Mahfooz's v1 Reviewed-by following the
   code change

v1 => v2:
 - Rebase onto latest linux-next and fold v1 review tags

Cc: "Barnabás Pőcze" <pobrn@protonmail.com>
Cc: "Benoît Sevens" <bsevens@google.com>
Cc: "Filipe Laíns" <lains@riseup.net>
Cc: "He, Bo" <bo.he@intel.com>
Cc: "K. Y. Srinivasan" <kys@microsoft.com>
Cc: "Zhang, Jun" <jun.zhang@intel.com>
Cc: Andreas Gal <gal@cs.uni-magdeburg.de>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Bastien Nocera <hadess@hadess.net>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: bpf@vger.kernel.org
Cc: Charles Wang <charles.goodix@gmail.com>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Jiangshan Yi <yijiangshan@kylinos.cn>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: linux-hyperv@vger.kernel.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-iio@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: Lopez Casado <nlopezcasad@logitech.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: message to <vojtech@ucw.cz>
Cc: Michael Bommarito <michael.bommarito@gmail.com>
Cc: Michael Haboustak <mike-@cinci.rr.com>
Cc: Pan Chuang <panchuang@vivo.com>
Cc: Rishi Gupta <gupt21@gmail.com>
Cc: Roderick Colenbrander <roderick.colenbrander@sony.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Stefan Achatz <erazor_de@users.sourceforge.net>
Cc: Vojtech Pavlik <vojtech@suse.cz>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Zhang Lixu <lixu.zhang@intel.com>

Lee Jones (9):
  HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()
  HID: mcp2221: Synchronise rxbuf access against raw_event callback
  HID: logitech-hidpp: Synchronise send_receive_buf against raw events
  HID: sensor-hub: Serialise synchronous read teardown under data->lock
  HID: roccat: pyra: Resolve USB device from parent in actual_profile
  HID: hyperv: Validate VMBus packet and payload bounds on receive
  HID: hid-goodix-spi: Validate package sizes in goodix_hid_irq()
  HID: debug: Hold driver_input_lock while dumping raw report descriptor
  HID: playstation: Cancel DualSense output worker on create failure

 drivers/hid/hid-core.c           | 16 ++++++---
 drivers/hid/hid-debug.c          | 12 ++++---
 drivers/hid/hid-goodix-spi.c     | 34 +++++++++++++------
 drivers/hid/hid-hyperv.c         | 21 ++++++++++++
 drivers/hid/hid-logitech-hidpp.c | 58 +++++++++++++++++++++-----------
 drivers/hid/hid-mcp2221.c        | 47 ++++++++++++++------------
 drivers/hid/hid-playstation.c    |  1 +
 drivers/hid/hid-roccat-pyra.c    |  9 +++--
 drivers/hid/hid-sensor-hub.c     | 29 ++++++++++++----
 drivers/hid/usbhid/hid-core.c    |  7 ++--
 10 files changed, 162 insertions(+), 72 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

