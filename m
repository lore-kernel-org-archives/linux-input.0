Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.70.206.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952959;
	b=31jmLMRW3CTM+FpGBG6NSGNPQhDmT6W8r4zKudLHZ3/FgvEaxSeqJSXofx5xaR2qOg9F
	 tBquj5Z1AFStUZ04uwmemSboP9pFTGSiJl/QtsxqgSmERWppOuVLheEtSWLSA/hJlQ3Xq
	 mwKBKvSiLvR2m6wHG741nTUEd1jLyFU8TX0BoY75mBfJ8xlQvSAKQcSFAgCvGU7BWGJo6
	 vgEGLl3HY23onFUOtjzlVgHNs7sVNFMF85FBa7O3rYaon2VExanny2bEMI0Gpy+nUaXOO
	 Xj4cTZJ0CZwlUDHMpvKQfDeWrmgJSKeOsJSiPz2B74GpWnvjNxS9bFVVxYn4Gc4Nbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952959;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=w8EYUsQN2G5a6Z1TU8738GKGgQ/CJKw+9gCuxjsXLIU=;
	b=NIunewj8h0IQtmMz7rG5mpwMs4FNc80vqtHZE8bBkf+TyM/y2ScuVqWsbADsX5Ee5rCJ
	 ZUNgsQ4A7Q9dtCzkO24Lila6rNuxWphyytkYcDWMasfW4SF7qQrSQNl2sKVaA0vT+XT3B
	 w7C7NtemCmpEcTw5D4hKLgNxG0FtpI5SaeXJi5Lh3F9S5v/OTOpoFQcAyLtV3C2/Y31Z9
	 OlU/zGbGXCufmYG4Jqf5kMBoLfUEAOsVnk3vPVnH/P1umRmZ2qFBK5LocYeywt5XRZ61J
	 MA98PnCL6/ZkMapY1BpOBXgPF5MZx2j9cqEojKv2VtoJrj36m+ubYcV4s22bGHfy5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honor.com;
	spf=pass smtp.mailfrom=honor.com;
	dkim=pass header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=knVvorSh;
	arc=none smtp.remote-ip=81.70.206.69
Received: from mta20.hihonor.com (mta20.hihonor.com [81.70.206.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D92606A325;
	Fri, 11 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=honor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=knVvorSh
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=w8EYUsQN2G5a6Z1TU8738GKGgQ/CJKw+9gCuxjsXLIU=;
	b=knVvorShWOVRqQbNS3KOP+IOd9e1LwLQeCxQGnHI69v2Pe9a0b6BMjkYNPJnBCRJV3CrJphsA
	L55hzJ0vSFzoFDg+GMbwsvhh00ZTRuuHF+6BfA+3B6ASG8uMLbDcTjDy3L1sd6tKG8P5OmY8qwr
	jsIvSXO+/TEde4j8j+4lRY8=
Received: from TW001.hihonor.com (unknown [10.77.229.151])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jlsbT0hvGzYmGYX;
	Fri, 11 Dec 2026 09:35:49 +0800 (CST)
Received: from TA007.hihonor.com (10.77.205.64) by TW001.hihonor.com
 (10.77.229.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 09:35:48 +0800
Received: from DESKTOP-DVNRNT3.hihonor.com (10.163.20.60) by TA007.hihonor.com
 (10.77.205.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 09:35:41 +0800
From: Yupeng Jian <jianyupeng@honor.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	David Rheinsberg <david@readahead.eu>
CC: =?UTF-8?q?Filipe=20La=C3=ADns?= <lains@riseup.net>, Bastien Nocera
	<hadess@hadess.net>, <linux-input@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Yupeng Jian <jianyupeng@honor.com>,
	<lihaitao10@honor.com>
Subject: [PATCH 0/2] HID: make HID++/uhid probe wait suspend-aware
Date: Fri, 11 Dec 2026 09:35:00 +0800
Message-ID: <20261211013503.6008-1-jianyupeng@honor.com>
X-Mailer: git-send-email 2.44.0.windows.1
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
Content-Type: text/plain
X-ClientProxiedBy: TW004-1.hihonor.com (10.77.232.85) To TA007.hihonor.com
 (10.77.205.64)

When a Logitech Bluetooth HID device (BLE HOGP) reconnects, the
hid-logitech-hidpp .probe runs a sequence of synchronous HID++ queries
(protocol version, device name, battery, ...). Each query waits up to
5 seconds for a reply. If the system suspends within the short window
after the reconnect, the userspace that answers these queries (the
Bluetooth stack, via /dev/uhid) is already frozen and can never reply,
so the probe blocks and suspend cannot complete: dpm_prepare() ->
wait_for_device_probe() is stalled, and systems with a suspend-timeout
enforcement can reboot.

There are two layers of blocking, depending on the device:

- hid-logitech-hidpp devices with HIDPP_QUIRK_FORCE_OUTPUT_REPORTS block
  in hidpp->wait inside __do_hidpp_send_message_sync().
- Other Bluetooth HID devices (no FORCE_OUTPUT_REPORTS quirk, e.g. the
  Logitech M720) take the raw-request path; their blocking point is one
  layer deeper, in uhid __uhid_report_queue_and_wait().

Patch 1 makes the hidpp wait suspend-aware (wait in short slices and
bail out as soon as a suspend is in progress, rescheduling the
initialization after resume). Patch 2 does the same for the uhid report
queue so the raw-request path is covered as well. Both keep the existing
5s timeout for normal operation and only react quickly during suspend;
the cost is that queries issued during suspend fail fast, and device
initialization is deferred to the next connect event or to resume.

Validation was done on a device that reproduced the stall reliably:
before the fix it hit the suspend-timeout 2/2 times under a fixed
reconnect-then-freeze test, and after the fix 5 consecutive runs showed
no stall. Failed queries are degraded fast and initialization is
completed afterwards, so no functionality is lost.

Yupeng Jian

Yupeng Jian (2):
  HID: logitech-hidpp: avoid blocking suspend on HID++ probe queries
  HID: uhid: make report-queue wait suspend-aware

 drivers/hid/hid-logitech-hidpp.c | 54 ++++++++++++++++++++++++++++++--
 drivers/hid/uhid.c               | 16 ++++++++--
 2 files changed, 66 insertions(+), 4 deletions(-)


base-commit: a83d4fffab6637a48137b9d988f39ec7e12336cd
-- 
2.44.0.windows.1

