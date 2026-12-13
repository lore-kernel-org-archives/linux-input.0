Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175909;
	b=zYYB3GcNJyU+suVDwnT00mfTasUSqwk/EWJtsx67viUNvE2toSQ917DS0KGWhV4qb6Kx
	 WlNblGfVroYZ0TUYsJC8+16uD6vuXxY8ZjZMCnKE8n3vsQ76MR0peVA0WMfYautwHYBr6
	 bT0Rz3sR8qAOP3LX5dmdvBvOejTQklPSo7hH+SQ8jAdqaDEqIVCVzFSGDGeIIlkXtpyd0
	 VfDBnMBpX+QurMfY/Xy/NCeyzIFowCox3Y263oLzlI8Sn8l5f6ybD1O8rEAJatKMCy7id
	 3w9oJQX7eHAd3/Vrss7kq3yIR1NrtExbfQ6uAtm+Zf8KcGFbazHoLKHNslrR4fQRHcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gsmiIS4PNtbLP8QOrxB1nXJJ0O6keeVZ3Ek4nBenEHs=;
	b=4Z7h68jv36lCm5MgI5lOA1qjOmyrp1qas16JjKbsqXgzj1ioTkGJpgTTuw+kVGBdJgz9
	 2htvz8kUkEopyotd0QpSedC24BssDWDddQ+GnCyJh5voAxyDoXXNh6XuEvtzOmYmdOtS2
	 0N4c+MjExJzCUV1kyxW1NAUzzEV2gYwTM/9ARkXqATwuHjZYc6937JxVT8Rw93tETd/px
	 vgU7KPtSGQrjIwr/a0MLwpd76FcoIcyoPWGeHJ5zWO0dioNC+RlqIPz5BeZ9BoNiUaCK5
	 LhEpV2wsKfnMWAGt/XCYTmPf7VsIpUKM4/0yJjrBuE1oai5UKdGvd8CUVn1vNyk7JKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYtOjHXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FABB606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 15:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FABB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYtOjHXh
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so1180315c88.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:31:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175908; cv=none;
        d=google.com; s=arc-20260327;
        b=IJXUbKQ9xSY6bGs6kReOs8GAG+/v8XSiFJ3CXmUKJHZnngxcqmk5TAgjPfyoNOtjKq
         +rYyVnsicwni6SIDE0NMFVICY2xuMP+x4PIF/YjLGyygzxhKUJetKMFhgojDVnsJ/lFo
         0v3SVjM3JZu5QiP0YFEXfuB6nKXuPxHe7yNhN+14IHUDZzdopIBhTzBcjxEAxIZof5m6
         Cn28Lw2ejlrT1yC97A1T0u7/aM1p9Yep/uGUxvJVOuRUI0LL09qNVc5fbwvCTXfeIEIK
         eCumpFt7UAq7vEPHV/gZSgWulovvQm7hxCZweu3idG+yV89cpV8pEIGe/QBuNLE2RF1T
         oTMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gsmiIS4PNtbLP8QOrxB1nXJJ0O6keeVZ3Ek4nBenEHs=;
        fh=ZkfBvAFZFubPajNoisYc4PBcF7vVBIG0x5NGG11UjDE=;
        b=Gq6vRIgHgyNqA2E04fdt8OY9yq/h0iY3wzApV5k7btRvFAS/SEx8h5ntTQL/FvlVxz
         h6gDD25bRJXa6wV1p8wZ3CRllaEDkYYbNj/9CFvtFjIYcwH7lrWTBjdp+h514BVpIqMJ
         SX6Nzwru0rawgD438nr4220xjOKbzlH1AX9KVhcd+9T1kjKXktRDEf9oh44kJE8j/6p4
         VDgKVTLIUd5e7LgGtukFysTCDXtBdv9hf3mQpnenFCjiTY90H/4e0DZdHPZiiUG0ha73
         PSNCLPCSj5jv5s96Cbyf8CWAaFs8mS4+iFIsr+qTExw2xPrPhejRQkrWf0nSoC5Y15Qb
         UJAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175908; x=1797780708; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsmiIS4PNtbLP8QOrxB1nXJJ0O6keeVZ3Ek4nBenEHs=;
        b=GYtOjHXhVIPuDAwil13bvyXJUeDk108u+9XQit5cndY6QzqEZ3I00uq6e8Ce3vbAID
         +FefuugxM7C9OCe95GV585SJDFAROx5CK/tSCdUa+ZEjP4Z4AX5L4M0eVF4YlObPaDyU
         XfUsn+QJpuEcdBba428Z5TbBBiwaBoBUuVui1kUgVk/yp/l2FOjI5A2/Th+eQBO1bbT6
         1WR80aFvXMNeQoyufMSAPP9iqsC2u5mJJAgZSMTXKFIMMFJAnElOahQLyFDOJmTVB7Ar
         PPIuWH32FlDHDAyNfv2Oc7rdqcev8ZDTX18YsfRsMTKRCMF+cvdQv6IUxsaTBBH2K2Ol
         Y9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175908; x=1797780708;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsmiIS4PNtbLP8QOrxB1nXJJ0O6keeVZ3Ek4nBenEHs=;
        b=FIXg70TttT3DZ5QmWeac6p4GfEYrlkXBmsOCPKyiuwOd4gHFcpaMo7BnXp5WPgazy9
         VwR6JWPX98W9QHSErIGUrxa1hT7miHAhaaBaUWuBmI91lmba+duBeKzOTq7KliUiDNPG
         a3ei92BXmVuYdH464DD8dtgrSJKDtvLS8+WODemueZU2CY20pmYQskN0XhWljxHUNwAt
         NqpEkDl27SCojwEY5isYErRJTPx2L+3XvZ0pjV/+VutS6FBJELS6KwnTredXHu3D0iwd
         4FXQZhe+b5NBIm/80fxG9qvBFcvih0f7lZyANsNIVoy41837iH/J0VMj18v8glTcSsZt
         6Xlg==
X-Gm-Message-State: APuU4Z//JKrZBEEAiT5kUD+nKBg2qCAbLN08ieniKA8mIOdMhRxo40nD
	09vBiF2iE6osHJBg0UycSVJ4jHBRzYhzgsfhfgK0ISdh3DUOwK47pMMmAvRRV+At3sweF4QUn/W
	hc/nQezc6zrzHsvDUPsslvJyhww2o0QAYkI6OYfzXeb0I
X-Gm-Gg: AZFdTZfPbCQbnypkj9YBETmM7231yAtuCNvsD5g5xW/Vb9TkFC0SP4KRvSOyfRf84xb
	abbKQDjEQEqafG4T4483ekWhebF0YZQ0xfmemAaOBRv4fy8tqQwKKYZLyxRlfURnSqG4eJe5XKK
	DzLQkR0gHpLdGT/UN4D8C+lrNB+MKLTlRFAHWyJ/sPOB3FLSgwDPvcK33UKEejdP3DFZpsh2RDf
	k029UiwZoZ+uzP7E6s7SGOFL/UGc/Y/itqI7L2B+YRcIiYbEp/q3SJc8N4sRskGbJlp6r7OFk3e
	R56r3CHxz1e1clPRkdhoi69mTPMTBKdM2YJCDMDfm/vAS/R+BY2dVgcV1PMbBrEjXghEiAHcjOy
	R1lSH9YNnR6RMz9R7n4mNcART7yDi6T+TsZLlQQ==
X-Received: by 2002:a05:701b:4291:20b0:1b6:2066:f506 with SMTP id
 a92af1059eb24-1b621b760c1mr3710055c88.32.1797175908344; Sun, 13 Dec 2026
 07:31:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:31:47 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 09:31:34 -0600
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 07:31:47 -0800
X-Gm-Features: Aa3M54oyZsLgnMu0pVeVaX9X4HfhCI2FV7hbtrf3ILoOjiU9bxNK5ia3GteAh9U
Message-ID: <CAFJmquApYqgyo+E3QZwxw0Pe5w5unM6q7yB6ojFuUpagE2b7sg@mail.gmail.com>
Subject: [PATCH] HID: intel-thc-hid: Fix runtime PM usage count underflow
To: even.xu@intel.com, xinpeng.sun@intel.com, jikos@kernel.org, 
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Qianyou Wu <qianywu@gmail.com>

During PCI initialization, pci_pm_init() calls pm_runtime_forbid(),
which sets runtime_auto = false and increments power.usage_count to 1.
local_pci_probe() then calls pm_runtime_get_sync(), bringing usage_count
to 2 before invoking the driver probe routine.

Both quicki2c_probe() and quickspi_probe() currently call both
pm_runtime_put_noidle() and pm_runtime_put_autosuspend() at the end of
probe, decrementing usage_count twice (2 -> 1 -> 0) while runtime_auto
is still false. When userspace later enables runtime PM by writing
"auto" to power/control, pm_runtime_allow() decrements usage_count
again (0 -> -1), triggering:

  intel_quicki2c 0000:00:10.0: Runtime PM usage count underflow!

This also leaves usage_count unbalanced against quicki2c_remove() and
quickspi_remove(), which only call pm_runtime_get_noresume() once.

Remove the redundant pm_runtime_put_noidle() calls in quicki2c_probe()
and quickspi_probe(), leaving pm_runtime_put_autosuspend() (which
already calls pm_runtime_mark_last_busy() and drops the single probe
reference).

Fixes: 5f420e8215c6 ("HID: intel-thc-hid: intel-quicki2c: Add PM
implementation")
Fixes: 6912aaf3fd24 ("HID: intel-thc-hid: intel-quickspi: Add PM
implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c | 1 -
 drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
index 29319b6..2f57214 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
@@ -756,7 +756,6 @@ static int quicki2c_probe(struct pci_dev *pdev,
const struct pci_device_id *id)
 	/* Enable runtime power management */
 	pm_runtime_use_autosuspend(qcdev->dev);
 	pm_runtime_set_autosuspend_delay(qcdev->dev, DEFAULT_AUTO_SUSPEND_DELAY_MS);
-	pm_runtime_put_noidle(qcdev->dev);
 	pm_runtime_put_autosuspend(qcdev->dev);

 	dev_dbg(&pdev->dev, "QuickI2C probe success\n");
diff --git a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
index ec974d5..52398a9 100644
--- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
+++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
@@ -688,7 +688,6 @@ static int quickspi_probe(struct pci_dev *pdev,
 	/* Enable runtime power management */
 	pm_runtime_use_autosuspend(qsdev->dev);
 	pm_runtime_set_autosuspend_delay(qsdev->dev, DEFAULT_AUTO_SUSPEND_DELAY_MS);
-	pm_runtime_put_noidle(qsdev->dev);
 	pm_runtime_put_autosuspend(qsdev->dev);

 	dev_dbg(&pdev->dev, "QuickSPI probe success\n");
-- 
2.56.1
