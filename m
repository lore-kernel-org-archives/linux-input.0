Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814005;
	b=bQ2nF5I4qoqVgvG/6+Pa4iFV7qWrec5JMKxFRhzYWuqwr19kwy2p0Ma4coSWSYjI3bJ3
	 zvDwBK7WkY/604P36pBFiqzraGf1FUcFIx0RF3MpLsic6rlAFirR7Kd9nkUzrfTKuxrn+
	 Bs5tz7SluzUwHta5fMJE4QnZx1VGW8t9QlRv/wOOiqp8ofZSBKS6l8PXJ/HMJiVxK0KnA
	 yJhQXfQOfdC78NEakkC7fVWjInlI6f6FgKi86iyF4q0pkwjdLRGp5iu1TbjbksLNSD9b2
	 yeXNjbCwFFUKP19pD+ltU9DSnCSr3LnnWQuhGjmNMg5pL3xzl2eLa8U1Ewu8b/bseMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814005;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Wwfz4nPapHvUh7H7rfI/oPYiwda/flMMKnz6xnwmk34=;
	b=klTgn8JaLB5dMXNNt3jIkb+wR8wlonKmSWF/0bLgsXxDB4dlHzLRV8EvxjsSDi7UMOOV
	 PB4joar66njqv/JxEUwCRsnWVA/kpGlbP+QAZtrFXuZ/ofMMCPSlsiAmEkBef6iCyFmCP
	 M1Ehra0SpfrNFDoEv3OtVkofX8VB0g8dtnJwdyQDZodpEg/hbCAIPwNo/XsoFuVaRg6Vo
	 /JrsjxtQkSPQ4TYktIFbbdsH19vWGWhrcGrD1+OlY82FEl5rflAtKQbrLOjW9QcK0KirW
	 HQYfaN6n64NPMF50ENhm/lM/RikuAGa4m4C2xWIKfQIwarnXEIK/0+YMa32Lbm8jyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=o05duKNZ;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5117E606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5117E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=o05duKNZ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3DD361320F7E;
	Fri, 01 Jan 2027 15:33:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798814002; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Wwfz4nPapHvUh7H7rfI/oPYiwda/flMMKnz6xnwmk34=;
	b=o05duKNZXwhhUsJtyzCljfuaxa/ZpdpfeArpSd1vXJW/pWSN13yDwh+WVN87MUcPYnN+VB
	I89kVnmmTozbIDeo85SOym4zXpEWg5JAqZLuw91CLiEeC21zInCZ0++aFWpRntzKYHNMkq
	MIAaWT+k0b8zJUJPhgUcTxswXBYdSvgseglXX6BKp19dnes2aJYAETlVfiVw7Vnpb920Em
	l3kZoQlXeLfMD3OShuIf9KhFtSCoAQIWik0KYnAIM9UFZPFwkI/S+euytPlDn864RqUxoM
	Gde09KkurVZf2A/MyNv9bzeQ5COPRkuP+IBVw8aYYXzduy/6FAqmHtXE4jhqsA==
From: Nikolas Koesling <nikolas@koesling.info>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	arthuriarleydev@gmail.com
Subject: [PATCH 0/2] HID: pulsar: battery reporting fixes
Date: Fri,  1 Jan 2027 15:33:19 +0100
Message-ID: <20270101143321.11449-1-nikolas@koesling.info>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

this series fixes two problems with battery reporting in the hid-pulsar
driver.

Patch 1 avoids sending CMD_POWER to a mouse that has entered standby
while the cached status still says it is available. Until that status
expires, each property read blocks for 100 ms and logs an error. Arthur
reported these timeouts and proposed treating them as "mouse
unavailable" [1]. This patch is meant to replace that one: it checks the
status before each power read, so availability is still decided by
CMD_STATUS alone.

Patch 2 returns -ENODATA for capacity and voltage until the first
successful reading. Currently, 0% and 0 V are reported if the mouse is
unavailable when the battery is first queried.

[1] https://lore.kernel.org/r/20261225200032.337072-1-arthuriarleydev@gmail.com

Thanks,
Nikolas

Nikolas Koesling (2):
  HID: pulsar: always check status before reading power
  HID: pulsar: do not report battery values before the first reading

 drivers/hid/hid-pulsar.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

