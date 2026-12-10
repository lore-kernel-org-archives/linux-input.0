Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916546;
	b=H8eXaAiWVfkX61XY+NbPNI5TJZ/EZegll/ud3Hae6cwgdSQtp9k2AuU6KgJGD+Hes8/g
	 Jpd0ivlTQAclx5qfL91Kbl3w0tEUx+VJh9DBLakbmjiqWKCwQwNKOB+6OwRuwJnqoxuwH
	 YRuZXqx0yMNfIe/dEQxwqWVGsXKuGw0T2Pzhj+yWkHMCrGfH7U3mR2aUPggQJ8YAzMMcf
	 7+LEgxyJ86teX2XmlCUQ/1PeZjes3fyB49RGtSPwXSYnctsK/+ztHO61Tv/D1x78JcHNg
	 weRM8V0zEqcFh8EkxwZqir5GaLdlDVa4bj1UKMrX/BpIpfogn982IkDKfAa+S0/WILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GwCC8yAmGwxgD+/8KLxrdfeRj02XnhoY6MVM6tThRGs=;
	b=svGIQCVC1NbnEZqTrQCOByrascPgdqIMxSAXSDyJqQtmhDGWnXg7Cdirkza26Of47tRr
	 72wGKRaTvxlnSGz/j+OvIpJ2yr5xiQYq50ffYBefMZABA0f83hBHFwuwycZVc282DGBjH
	 D7syY64UBSQHpC7tDUlQJg0UPtTpDxUuHmQqdphiTK4Czks+sQvxYlflcMTY3QxfhfKR6
	 M+dML2e6prTnG82c5LyUTGFHXlR7NPc3cjXHG/+Ckv9KKJm5lCjIacw/vRZ7lkvljxPaj
	 gLmR8g3HIiMB8R9KDmaruXMEG98YzdHzlrRQkEj0p2sHP5b2RCthO9fYufFZjnjIwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U0Q6k/gi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12164606A31A;
	Thu, 10 Dec 2026 15:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0Q6k/gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486A31F0092B;
	Thu, 10 Dec 2026 15:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916545;
	bh=GwCC8yAmGwxgD+/8KLxrdfeRj02XnhoY6MVM6tThRGs=;
	h=From:To:Cc:Subject:Date;
	b=U0Q6k/gieeEEKtLHqc72UXW6Zyn6GhvsrjNt1rBEbJOSMSZoWEn4Z+ym2r93x12yU
	 M9kdOtnWXPn0oJBFt248exswwr6+SC8lAhxq0Ip7oDTwZeR3X9Ph03AVNrljE5UmfI
	 WLHI13faAdm6SfofICfMxN6DFTVfM9Htcf459LryUKETIH1rCA5w1BpRNeWw9D7U8C
	 pGxwouHIr5euUSICXC8rCHsc8bG5uAMTdrTqDts/Y43WMiUTtgSOnYKjLoD2fYo1W8
	 FxrhVGYsr/F6nL/bDnmIT0ugnG6zOeDMkMVQNPpOunrQOKYJVakumj3LTQBvOIaQaI
	 cnMUgJbACbXFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Dan Murphy <dmurphy@ti.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Franz Lehner <franz@caos.at>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	Hans de Goede <hansg@kernel.org>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	Steven Toth <steve@toth.demon.co.uk>
Subject: [PATCH v2 0/5] Input: Fix work teardown, suspend, and SPI bounds bugs (batch 2)
Date: Thu, 10 Dec 2026 15:28:28 +0000
Message-ID: <20261210152859.2691009-1-lee@kernel.org>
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

This series (batch 2) addresses five remaining Critical and High
severity reports across input drivers, rebased onto linux-next.  The
fixes cover xpad360w presence-work flushing on start failure,
aw86927 haptics work cancellation on teardown, drv2665 and drv2667
haptics work disabling across suspend/resume, and goodix_berlin_spi
maximum transfer size validation.

v1 => v2:
 - Drop the two already-applied patches (v1 05/10 and 06/10), the two
   ADI driver patches superseded by Dmitry's rework, and the
   goodix_berlin_i2c NULL match_data check per Dmitry Torokhov
 - Trim goodix_berlin_spi (patch 5) to only validate max_size as
   requested by Dmitry Torokhov
 - Switch xpad (patch 1) from cancel_work_sync() to flush_work()
 - Rebase onto linux-next

Cc: "Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>
Cc: Adam Buchbinder <adam.buchbinder@gmail.com>
Cc: Christoph Fritz <chf.fritz@googlemail.com>
Cc: Dan Murphy <dmurphy@ti.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dominic Cerquetti <binary1230@yahoo.com>
Cc: Elliot Tester <elliotctester@gmail.com>
Cc: Franz Lehner <franz@caos.at>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: Hans de Goede <hansg@kernel.org>
Cc: Ivan Hawkes <blackhawk@ivanhawkes.com>
Cc: Jan Kratochvil <honza@jikos.cz>
Cc: Jeff LaBundy <jeff@labundy.com>
Cc: linux-input@vger.kernel.org
Cc: Marko Friedemann <mfr@bmx-chemnitz.de>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Oliver Schwartz <Oliver.Schwartz@gmx.de>
Cc: Pavel Rojtberg <rojtberg@gmail.com>
Cc: Steven Toth <steve@toth.demon.co.uk>

Lee Jones (5):
  Input: xpad - flush presence work on xpad360w_start_input() failure
  Input: aw86927 - use devm_work_autocancel() for haptics play work
  Input: drv2665 - disable haptics work across suspend and resume
  Input: drv2667 - disable haptics work across suspend and resume
  Input: goodix_berlin_spi - validate SPI max transfer size

 drivers/input/joystick/xpad.c                 |  6 +++++-
 drivers/input/misc/aw86927.c                  |  6 +++++-
 drivers/input/misc/drv2665.c                  | 15 ++++++++++-----
 drivers/input/misc/drv2667.c                  | 15 ++++++++++-----
 drivers/input/touchscreen/goodix_berlin_spi.c |  3 +++
 5 files changed, 33 insertions(+), 12 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

