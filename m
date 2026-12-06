Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569723;
	b=BLPX+AhMzAblinx4jsAH/68eAoMRntuRyQ7VF52j/iL9EmGeh/fdKa/tmmTOSTsss035
	 80UeZxp7r0sZ+8ENWXLrhkrbmfkoOTNhBR1L1Ou3RgRgaqnsJbvBE+pNle/EhoXZDmJ8o
	 KUzp6dFo4sa2islK5s2RwYVNet0fJD1MuF/vHro/1YZ8cPQNbc+3iFTjuSxUPeSUTasJR
	 W+XODgjZJN1t9lOUwQEYnD3Mp1PaCwbOGTUVOLYd6Zp697ND8I+8y8asnUn7qJjtvMC7R
	 WGDQzXKdY7ppEyQi19DkLiTfr6dDTnzdX27i9t6r4X3C1GQl55kZS5JSo4we2T4mjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
	b=u2sZe9B5lrcaRjBUW5XUIRofT1zU0uoAWjYw8BOMeZSot5XFwnOj9P2LiVoHbWh17i8P
	 w+00FieqfEQDYFXzFTdVS6HUUwqMHlArMJDuKEnWrZQK1hg0mL0TpvqGks+b6QGVk1UAK
	 11LfUB7/7LvryQcSnc0cKeRt+e5fUk7Yq67saAhZ8mA8qzvTvQCKzZwFjcmIfuE7zWl8X
	 z9aa/schPYibKv03H9mqs2h4G/HChfU2e05Y+wlbZGL9icueZROqFZyp83xjVHI/IUigV
	 BK5M0l69NyQ/jnb7qgAoe5S9V6zf8e9D7PoVf35ypsAhblmo9jbZC8l1DxlVCCzXfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqrA7qQ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5768606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5768606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqrA7qQ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so3279763c88.0
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 07:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569722; x=1797174522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
        b=BgqrA7qQiQCkmya3GXzCs2SC+HZ8hY/S1KSONbrtSTDO1CaTj7GI/c5XU4EIi7I6EZ
         t7YVAoe0whrEQ+60x2XbuxfYgPC8xlDCpGdgzwgVZi12NCDu45uHn53rQhRgZKcjhogx
         o6afOSc7STM1uQlbaN1l/MxR2GHRdtM6lU8/vzYP2PtLg/Zrw70iC6AKfh4/veLl7Wo3
         CSZdAOVoDlnQSI+3HbWkbh8zT8db8Q5/L0Zoq5RWKKyEK5iwt8nxey37vUchlSrBLBpr
         Eva8vyVQSdC6/BXju7QvpLyW1GjQz4ZvsY8GRY0zAjYLYGSRXr/6HQXmdJB+8OVpnKDN
         aTag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569722; x=1797174522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSqrlT6UTMli/3CVPRzBPvCrBhqgjNMzD575C84R944=;
        b=QvCkU3pPIsrCg7TQj6w5AxJc+2vNlph87g6XMiGCq4B6PViZVthMtUd+0FzvQ5mVIn
         8ADPIf0vYjJtkzmptspF6J7T2Bcf6yCZMExmcKAHdRX1MfJFTPuIqDDxPnGvJN5QmRha
         DzR0jSAiDY28GvUac0nzowb+G0nLz5VmT3aF6edk1vjw7LPi3Hgkx9XcIXEySz2AizqD
         +JbWOvVOZAChnntKVKEMfPzWJw9tKfdVztzuuPRvkrKX1YC4SC7yN/N5Y58EspJyqw0x
         28TEGpUo27MxWIUjkydeTOAAzdWbqovGYsEjoooSewj/YHu1stqBWE8OQql/cS1sFuVu
         bBPw==
X-Forwarded-Encrypted: i=1; AL+hErF4Oq4bkq3fYF1uW/V2Py8+aGpF0eOangS3TGTr+9HUCrj0zJVK1RSqpv1jSYe9BDIKFC/LbBxA0aagNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jOVitW/WUPKVcSxaQLjpHFNYcdkg3gE2KPiWbCSEHbFBYDV3i
	oWydiMZF7oyAsAjBzGnJyvyWr+xuOA1trrmYhKNQ0zPlpBcM8iglyMbt
X-Gm-Gg: AZFdTZcn6F5ricB4orLhjbifm/5rl/AeDZ3kqD3ukucJ5TYuwrHuZv6+JgQrLOK7XPK
	XXOyXJ5sZW2Iz03bAQGG1pTrQR5m5jaRrM6uhk/ZVrP5tyOGXjnKdBN2AQb8YGKGfup+SbkJ9ni
	0apwBSYRK0mBc0dx8JpLoi/EL0MvlH+GoR6lau/ouyYxPPb9SMKkjQysO15xQjPM0wCWTNYtOzH
	9kjZfLGYK9T7MBnk6aHoncSuKxqDIXBlxrzaehf74we7a7BCqXEx4CcmpzuIQ8xDjZmL2QPqeGd
	luOirJhaRy+aEsJJxmq4Wo2zwLPuQ+eN5Q0dwk6bmY5bdW8ceSsrxhHjeZJlGMT4Y16EjQaUQ9U
	wFCHwJtTqu+t35b+nZIXaR63tEiFQn4dgnbQKkSSptL0pGtvZIM5GbTW5xjCLWS5fYNRMpBgxxT
	JfavhvTDOo++zwukPtYoAvA25kA059/msfdbpD9rtiVxu4ouSJdLolFHuN26nffVqp+x2nT84F4
	ip6isVO+gMxtfCBsacQCmf3ExXgaG2JewDvqheK7vTSx4zAMpqX7qeiXeppMkY0nv63P/kIaRCg
	dwYIMOmSWX+zwcSRKgmgFe8aYmewFNNqaMZpmLTQkz6YJ+r85AP5oirJ9n8QlyItFDZVXM9ARHk
	aHOxthj/DKQNwXe+nu/yj8/8Zm2xlio4glVAJsUOSz866Y4HNKTgz+CKT
X-Received: by 2002:a05:7022:f315:b0:1b5:b713:73c6 with SMTP id a92af1059eb24-1b5d70d7649mr6593530c88.17.1796569721723;
        Sun, 06 Dec 2026 07:08:41 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm26598298c88.9.2026.12.06.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:08:41 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2 0/2] Input: cyapa - fix PIP wake handling and command-state races
Date: Sun,  6 Dec 2026 23:08:34 +0800
Message-Id: <20261206150836.1589315-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Following Dmitry's feedback on v1 [1], I reworked PIP command-state
synchronization to replace atomic_t cmd_issued with a boolean protected
by a dedicated cmd_state_lock mutex.

While auditing the locking paths, I found that cyapa_pip_event_process()
calls pm_runtime_get_sync() on wake events drained by
cyapa_empty_pip_output_data(). Besides allowing Gen5 runtime PM
callbacks to block on their own transition, introducing cmd_state_lock
first would create a three-way deadlock when an IRQ-mode command races
with runtime suspend:

  Command sender         IRQ thread               Runtime PM
  --------------         ----------               ----------
  mutex_lock(&cmd_lock)
  send irq_mode command
                                                  RPM_SUSPENDING
                                                  cyapa_runtime_suspend()
                                                    set runtime PM stage
                                                    mutex_lock(&cmd_lock)
                         mutex_lock(&cmd_state_lock)
                         read non-response packet
                         cyapa_empty_pip_output_data()
                           cyapa_pip_event_process()
                             pm_runtime_get_sync()
                               [waits RPM_SUSPENDING]
  timeout / teardown:
  mutex_lock(&cmd_state_lock)

Patch 1 switches wake-event handling in cyapa_pip_event_process() to
asynchronous runtime PM first, and Patch 2 introduces cmd_state_lock.

Changes in v2:
- Replace the v1 memory barriers [2] with cmd_state_lock and a boolean
  cmd_issued flag as suggested by Dmitry [1].
- Add Patch 1 to avoid synchronous runtime PM in the drain path.

[1] https://lore.kernel.org/b416221949886cab1f7c27ad2b5831a0@gmail.com
[2] https://lore.kernel.org/20261130031927.557229-1-hanguidong02@gmail.com

Gui-Dong Han (2):
  Input: cyapa - resume asynchronously on wake events
  Input: cyapa - protect PIP command state with a mutex

 drivers/input/mouse/cyapa.h      |   4 +-
 drivers/input/mouse/cyapa_gen5.c | 122 ++++++++++++++++---------------
 2 files changed, 65 insertions(+), 61 deletions(-)


base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
-- 
2.34.1

