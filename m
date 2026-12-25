Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.18.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216773;
	b=jrBUAfWU/NrLBILvQ1LgQ9DaqwNbYkZbxUqw1EW7yvpAkTZC3pCrTpqqrZrgj7/qeko5
	 e8Hq4izxTQMh3CE6hABqYd+bXPuayKn20U60xjeArFYdb+9AW1zIsWkrd9qMe3eJvKC25
	 5avyZouiFVINUnlU4cLOHKf+Mz733LEEo+cyjpOwq7Y0LEyNVgdVV+PuJ9lfOmxJZnUy5
	 zqsD094knDo8dGZGYdWo9YWLC+CE+nBB9MEZabmwTbnDdy/DdweZCQ5tZ7+6+RWmF4fCD
	 2TEyLxHNjZLAx6DcZEUvouD21BHe1xeV9h/p1zFkC8LjKPTi+/toD8KbS835h1v3Kyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216773;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Last-TLS-Session-Version;
	bh=i2FE0x6MyjhHmGG1BaO0E8ycp3mYRm2T21xvmcnwM14=;
	b=wIpZs9Mj8tP2ZuouJgMR3JA4yiQE1zV5yyepkR50px2Q/JRfFbNHQHiv2/6dE2lcyXL9
	 ujBZ2lYe+pTdT/t47ZyZMEIXNrus3zh/Kbk1632TEjoskulnE1Nc7w0c+BdbTT7nTcPdY
	 0T+D/f9nqfLU6DkF9OGAioyyHjAANo789F4iIxy5TCkjjldGidsOILrgpbW7Lpc6vP3a+
	 5Wb1qq6wqU/AKM4wmZDQlV6dFBNbF1xw0wDn7Sbf2qfA2oME2GrVp+GobvtRji9i+WmgH
	 T6LNdYKIOcvVSrdR9SJ/HTJrO9LVtOxF2/GcYizlm9KTgL09+2d4E8hinF13x72Xgfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonathandilks.com;
	spf=pass smtp.mailfrom=jonathandilks.com;
	dkim=pass header.d=jonathandilks.com header.i=@jonathandilks.com header.a=rsa-sha256 header.s=dkim header.b=CNY3OV9P;
	arc=none smtp.remote-ip=116.203.18.120
Received: from mail.jonathandilks.com (mail.jonathandilks.com [116.203.18.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39857606A31A;
	Fri, 25 Dec 2026 16:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jonathandilks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonathandilks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonathandilks.com header.i=@jonathandilks.com header.a=rsa-sha256 header.s=dkim header.b=CNY3OV9P
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9369D9FF9B;
	Fri, 25 Dec 2026 16:39:23 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonathandilks.com;
	s=dkim; t=1798216765;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=i2FE0x6MyjhHmGG1BaO0E8ycp3mYRm2T21xvmcnwM14=;
	b=CNY3OV9Pah7n+mdKM8ekgFf73jchivQ7KrgQJAFpkBsFgMJVPK8LMsJhQ7kxgrydk4E/s+
	pCLNLG1JJ0UYbB5P+VfX+SewOQ1jwwe44xoajjNZshO2Qmhd0EFef33jlyP9TKyFat7yFl
	Li9AP6CEd/HZ4uMEutUjEaKkxOuFImO5Xbou94CJkx8j7ry7X3ubjHNsGbG2y0RbTW5wxj
	KpdNeLmxV8GizvG/XPUx23ijwpcdm6q+WzggKpsDQlwiUH0phTfA+sTvTW3xJ0R+IkQR+K
	SD4MOUNW/Q1LmPbS7aHc/TFFsOdKsNxo+wrrPApTAuFcq4cfpweB/BNTC/JMow==
From: Jonathan Dilks <git@jonathandilks.com>
To: Du Yijie <nathandu@outlook.com>
Cc: Roderick Colenbrander <roderick.colenbrander@sony.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 =?utf-8?q?Barnab=C3=A1s_P=C5=91cze?= <pobrn@protonmail.com>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: playstation: ignore DualSense Bluetooth
 microphone reports
Date: Fri, 25 Dec 2026 16:39:18 +0000
Message-ID: <179821675853.562836.11968381470866038210@jonathandilks.com>
In-Reply-To: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
References: <SY8PR01MB9299DCC08E94B1569D076B62D1432@SY8PR01MB9299.ausprd01.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi,

I tested this v2 with a DualSense connected over Bluetooth, and it works
for me.

Setup:
- DualSense (054c:0ce6), hw_version 0x00000810, fw_version 0x0110002a
- Ubuntu kernel 7.0.0-48-generic, x86_64. v2 applied to that kernel's
  hid-playstation.c with line offsets only, built out of tree.

A script enabled the microphone through hidraw and compared the state
reports sent by the controller (read from hidraw) with the evdev events
from the driver:

- Controller at rest, microphone on, 10 s: 6573 reports with tag 1 and
  1000 with tag 2. No button or touchpad events.
- All buttons (except mute), the D-pad, both sticks, both triggers and
  the touchpad in use, microphone on, 40 s: 24575 reports with tag 1
  and 4000 with tag 2. The driver reported exactly the changes the
  controller sent: 77 for buttons, 112 for the D-pad (same order and
  values), 8 for touchpad clicks and 27 for finger up/down. The stick
  and trigger ranges matched too.
- Rumble and the lightbar still work.
- No tags other than 1 and 2 were seen, and no "Unknown tag" or CRC
  messages were logged.

I did not test USB, the DualSense Edge, or a build of the current HID
tree.

Tested-by: Jonathan Dilks <git@jonathandilks.com>

Thanks,
Jonathan
