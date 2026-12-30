Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624545;
	b=IAeBWn6dSqKszXme+S6ZEdJ0ExIYwfI46x9C6VqhfvZ85kXu8O+8Aocq0dgM8SuhxwQj
	 szUHCUeyoGtlHmXf8ME+AGnF8byVfj8S9aTv7qJUKOYo3FjBbHbIyMm+ohD1okqPBvi5A
	 DQ27ZsviBV3W1yae+5ahVAy/bNAvcKKPQ09ndFWRZE2Le9tzixOnmf4nshscvt7ZYPlHG
	 pvq2UzEv9bZU6NsL45/K2yh8qV4LVpqMi9cnvT7eHm1KX3xIOTnZdsBS2WdFdro0ADLjE
	 7/pGWO3qlZK4jO0zK6o4CTBS/ZoEkOFAQjk20aX+/3bnmy7TUo3738ZWHs8Y/601DQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
	b=epQlmISgzAMpyNUiXQ6yADTgkcMLicbkwLdzI8q5HvqNMOwWQa8AT6pETSfV30PrrVuc
	 fNfRmwNKJZCjkZo99fXSdQKyfJOTqeN/ZfYZQm3ZOBRpEFs7soiGNzUwSkPbo8JjaThBW
	 m/Pt+JVUqzoWigoua7aKhdasyOZvvBXZQ3l/yEpr1dQOVcMJDS/lteW8VN/069Gf/GI1Y
	 L75qCTyZnN4wLL1g0PYTtE7eU5Y2P21JVEc/LiLUZoL/OLhSY4skdliYwUha+KmkJ9crE
	 y/7g1kJS5c8LKC7VIzFEaDb6cDHFMbtpUDycGXFHULdlLQ9wRn4F49p9I1sdCGlzo3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A81D606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A81D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoJK5L2E
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso2362167a12.3
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 01:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624543; x=1799229343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=WoJK5L2EQkYTTlpAXSa3lHOO2WOHBlsrFFumS0pbzya9rPZvpYQ1AXMRwcy9AnlE7t
         a4DNqWCDqzAaHRlurYIin+yQclM/7ygujlvjsyMwojtrnS4ge/2dug79sv1LAb4g72qt
         7Sgu72Iyf5plMdt9WnwJQ5BdK2fEN3w6zkPitovPC+ZfwguqoZWhAKDdfs16uDTGwlPR
         hVcMzmcHHF6iTxSzB/gZlzRm613UKyDrQhwPdbPQvcNDSO3uIUkUFU4FJUXdQjucqFF2
         uI1IGori33Fn5ENEPZf478qBFFSr6yNCjLyCpN8rIl9ZBZ23mbs8M5rz3Na2t53HghPv
         JPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624543; x=1799229343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFCAHt1dFrN+LZfr8t6Ga0ZUMyrlUmXXsiOisz+t8A8=;
        b=fObQQYzL8EgaiWlMY1Aol+c87ezk61fMjhs3NvCp9rqNT3uo1Gix0E66xlq/kED0nn
         yJ39BQ3A24sGjbr/YyxJlpcHdlhZKuPIBjc5YU143GEyMGeA61XW1/QBLPtmJ4PShJLN
         FiiErQK341LXbAET2lpInV+ASJA8SBNMKXJ3iQgjwO1YN4Weh+rRDViHrq0NcxZceYNx
         M3laWLIU6AhVj9gxGaAAS3H8sGO3CxcuCGT23UHt+r2kJiuvTmXaIdd7sHLpoMu52yb7
         GLoPcVPL2YN40gpTMez6RXjeIbDlaEY/LcVmg37qtjBB/JyYfUjlqs+J/fqT8jKNEMcT
         UeCw==
X-Gm-Message-State: AB4q+uFZAKTpesqWFr3Z/5YlagX6uFrgqNXM/WDrlCUFnuv5Ms9rK+Sf
	YnQ7sEj6QYpAkQ1bxFRlD4WNJlXql1HGT/48f3i3LirPAbu2QKrObzUK
X-Gm-Gg: AZFdTZc8hQ8f8VhN25UCggIot8xYMzb+YmX0VXLuZpV6QiGvEU/sW1luaEanESsfByW
	qr4pH7dxKvk3EPaCC3M2e9REhuTXDYLmA3vFleqadnpVzEQwMEA73237NhdrpeK3PK5oupvrfTt
	USrdtrXoR+rfdaupykH22f9ynZbz3k+FoZNe6ZGXNMWDIdEhcru0AgXqT2WfzGiWMN9L23x+VFX
	hmj1sT9C/HSyren4JKxqTN3PVRvrdUvQlCpkb7jiUHH1tVdWDevr8J+Q8LY35pJXEnN+YRtdPS5
	BgPdNhvie1czIMzJOu+rlQNZEkz3jBd4CHbBHCn/kclQYhWUDQyENaHEkSo4ONAA3iZ2J+/VTYs
	u5WR30oLIt448C7/2soV6PoX4IveQWh1rGeFR5PzonCnoqUarvh+tidZRcL44yNJn7hPsTu0LYN
	OWreugPmlvca6Ktj2LJBLdvsYapp+s+JYYWwBm11AJeJ36VQcvcHCEynziXBwCTgQCSY0Fq+JGI
	OzfzElZIWjyRcp3uZio1A4K6+ijashOAvM+SM13HM6d4gUWhABalUgy1rOgaycc2te0VQpR8Al5
	gq5jeNB23CPBxmK1XIDjnxpyyNxocxQxqwYIfkm7SkGKwo8ElSUjabXnZax8dAfxJBolBSI9gRa
	mRkxdrI/yv5AQWrFVQZdEuhU8qGW1KTVWJK1isLFIOodRcxE=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22670876637.60.1798624543488;
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:43 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 0/2] Input: Add Nuvoton MA35D1 keypad controller support
Date: Wed, 30 Dec 2026 17:55:35 +0800
Message-ID: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Dmitry,

This series adds Device Tree bindings and an input driver for
the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns,
hardware key scanning, programmable debounce, and interrupts
for key press and release events.

The driver manages the peripheral clock during device open,
close, and system suspend and resume.

This revision addresses the review comments from Dmitry Torokhov
and adds support for the optional reset control described in the
Device Tree binding.

Thanks to Dmitry Torokhov for the review and Conor Dooley for
the DT binding acknowledgement.

Changes in v3:
  - Fix the stray space before the tabs in the Makefile.
  - Document why the running flag is needed when clock
    enable fails during resume.
  - Remove the redundant running check from the enable path.
  - Drop ma35d1_keypad_release_keys() and rely on the input
    core for key release handling.
  - Use for_each_set_bit() to iterate over pending key events.
  - Use devm_kzalloc_obj() to allocate the private data.
  - Acquire and deassert the optional reset control using
    devm_reset_control_get_optional_exclusive_deasserted().
  - Clarify the scan timing and debounce intervals.
  - Collect Conor Dooley's Acked-by for the DT binding.

Changes in v2:
  - Add optional resets and reference input.yaml.
  - Fix interrupt, clock, and keymap formatting.
  - Use guard(mutex) in suspend and resume callbacks.
  - Rename error variables from ret to error and explicitly
    return 0 on successful resume.
  - Remove the unnecessary linux/mod_devicetable.h include.

Link to v2:
https://lore.kernel.org/all/20261113084852.32727-1-fyhsueh4linux@gmail.com/

Link to v1:
https://lore.kernel.org/all/20261110111419.89535-1-fyhsueh4linux@gmail.com/

Thanks,
Feng-Yi

Feng-Yi Hsueh (2):
  dt-bindings: input: Add Nuvoton MA35D1 keypad controller
  Input: keyboard: Add Nuvoton MA35D1 keypad driver

 .../bindings/input/nuvoton,ma35d1-keypad.yaml |  75 ++++
 drivers/input/keyboard/Kconfig                |  11 +
 drivers/input/keyboard/Makefile               |   1 +
 drivers/input/keyboard/ma35d1_keypad.c        | 391 ++++++++++++++++++
 4 files changed, 478 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
 create mode 100644 drivers/input/keyboard/ma35d1_keypad.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

