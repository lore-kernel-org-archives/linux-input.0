Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861853;
	b=w+xVGg+mwKw/kDqyxToPD4r8/9d0U+S9iKLtVuQEozuyQPdkN5IXGbmXCoSRPqM79xna
	 wQu53FZcnNG+j6KFHuhomDWPizLKpmI3r5+Ml05VBgdU6jyT83ZV3WBcI1g0QeiePAZm3
	 tT9yceo1UGfi9OtU24hGYz9TmumAfG9X/URA/Sa4I+WAga/3prdPt21Okg6UJZRpduh5M
	 Mlk5RfCxyGAaMiWG4K8EPzcWQ8jpKHsXGP52sc2bkCiNQWY97Xz9zuJNtykHPmqGSlsik
	 /tamkWyBdFrnTm14nhFKPBIj8oSRp7t8+amMwOsGYGJ4kO/DvKI905koodD5lSjX2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
	b=ErpWtVMSKkaTe7NYRE+CBd7H8ENhsKRgGPbzVCVJg3kP1cyiDtPu5iDEGWGwOEz7Br5b
	 YA8J4GrvyImsl0VipeNRChIQGkh3bIywdI+Zl6Bc/MpM5VhjFr4pFxgVmoyJDOqQUZ4fD
	 4PAplCwPX1seZV1+RySmT3DQVsp6tP4wEZgsIGs18+yFpcMbiXsR7glvwIra4vLtXP4Vy
	 t/UajfoJxcm5Cxkk/JuLkRZKwOIYhxLYbxfOnCc7/0ZYIueaybd15Tv3oHqtLs7UcLTyV
	 GvToD04Rht3/hMfLNko1Goa/K4hjGi58TT00evJtkGmpLUMCpBkc07O5Tiu6ROhWFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tsf1/6zA";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61E8606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsf1/6zA
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so2645315eec.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861852; x=1797466652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
        b=Tsf1/6zAA7Wflmafax2qpUsxA5k/HIzATTcnT79ntPEW4ElKkH2ve/22ZqJsuh6Y2O
         y2mnfcTAS/qjSKegd5p1QITAIsnMSWSN7X1oxr3ZhiHjG9+oalnrEDT6uzGqqp9Mt6iY
         Ww92OBI7kFkyqv70hkdJJdwIfGIDhLKrlwTXuj31r1i7hpbagnGmTApTO5KPCtuFm7Xs
         Cmt1ja1j1te6OAnsPo/850r++qdwc/5FF8J3WAdtimK5bXKhGL5wdFtq3yIRUif16yEl
         qe4yUnwXW9ylxPNiIM8ubUPZ0WyFkvexVoqR1ilaDm+vbIEzlGnlYmjEnL5djKIFssBF
         oxow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861852; x=1797466652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
        b=27c+2PzI3M9acEfQ1ta4E76HSHjZg6HN1xGqcRDZca0lSG9UFZJODIGTnuwhTkAJQy
         gcHeQqwBHv2iD0TWQEzKJnF832R8Svt4NW55SmhM4pVomIHhXothVy2zvE17oqt0V5/O
         cXMPadFU5LtX/YEQxtxX44laFzNauW65Ipi1KeOcpB9hqeFpeZYP6rzuqydudKWLoCKi
         iPDksxQniDaEoQ2GiYoAEHPpIYQP6ZBCKJmYyFBboIqWg0qq/SmrkGlywwpZyyzFLuaU
         4v1s4BA6h8D4nxg7v7CxOkrhq8V4Pn9t6+BAYbvaUQVIKPgEkJm8r1KMPabqcIqMI3Zq
         UtvA==
X-Gm-Message-State: AB4q+uE6WtsYiVmO1jqFSt9TaIQa/5gKbPbnSDZrwKPHTvWbPg9iP+Mv
	JiDWhneXV1mrnyst5wPHJb0nyIHzT3jO8GYy8uKoC3jLyCBbGulvp4v2
X-Gm-Gg: AZFdTZcFTSBUzW4ho3Z0mixCURpyMd8Xg7ug2pb3WqUzPIOz0/XCwOILyukiTRHW7tf
	NQ5HoYLRkCXriNN5TMplf9JGW1wmmE7HobwpnBFu6OJnQ67lyUNxfImy93qJ0gBRvsbTF6HqWKB
	M0eMkygWBBvgeW1Gs2YUR6nsJDoH4TnHpc8P5IyHajme0mrLRHR8vVaDQq2fBzR4LD9X3apr7qi
	TP3bC1xSMx5O5U41VqucBGHERmqJRsdOgPt9vasKBHrdQa6UpW6pH4B9A3L4nvRrIhfcGdyvsMB
	Iu5jufy0rzlHvT85lVt6um+Gw8emLBcbcWjo/EulqiE2OAKqfGI+YhoIK6cZy7oxHZ/zzmazcMw
	R3ud9ckTNnn69pqXGN0IRxrgqbXLjWkZ74xB91BDGGNGk8AkrJSwMtU3Hv79OKxaz2V+kF3TdnW
	tr9niEysd6u/V6adrEKOf2bUk/Iye+aI1NRyW0rJwJQneyLoaeBoy7sRP9JXzmp1DrlJjE46OgP
	OA0JVqCRlWDbyyWjtSTUwSO4m3aoKP59jpvoypN8SWnOAOUg/6MmF7Tca4lI1O7n95dRrpuKOLt
	0XgWMbhrA+WFF/U5VDmnj6mQC52uCUuUg8YY4W0wQStMe30opwrd6t4ldJV7aU7YA52P8cR9L6P
	hcxrpGEs0a2mu5WyvB+KCo8QbHBLVgA==
X-Received: by 2002:a05:7301:18a6:b0:385:b8f4:755d with SMTP id 5a478bee46e88-389bc359b6cmr4015598eec.20.1796861851692;
        Wed, 09 Dec 2026 16:17:31 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:31 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Wed,  9 Dec 2026 16:17:19 -0800
Message-ID: <cover.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Claw's configuration driver talks to the MCU over a single control
interface with one command outstanding at a time. Suspend and resume break
that assumption in three places:
  - A resume that resets the device leaves the driver holding state the
    MCU has thrown away.
  - A reply can still be in flight when we suspend, and a store issued
    against the suspending interface waits its full timeout before it
    fails.
  - An RGB write issued while suspended is dropped after the driver has
    already stored the new value, so sysfs reports a setting the MCU never
    received.

On top of that, three other issues exist:
  - Four write paths end with SYNC_TO_ROM, which wears on the internal
    flash for changes that only need to live in the MCU's working copy.
  - The RGB family reads and writes its state with the wrong lock or no
    lock at all.
  - The RGB work item sits on the deprecated system_wq.

This series fixes the above problems in 9 patches:

Patch 1: Queue the RGB work item on system_dfl_wq
Patch 2: Add a commit attribute for MCU settings
Patch 3: Protect the RGB state with frame_lock
Patch 4: Keep RGB state in driver memory
Patch 5: Re-init on reset during resume
Patch 6: Drain in-flight MCU traffic before suspend
Patch 7: Defer RGB updates while the MCU is suspended
Patch 8: Add RESET_RESUME quirk for MSI Claw
Patch 9: Add ABI documentation for hid-msi

Greg, patch 8 is included in the series so it stays testable as a whole.
If you prefer, I can send it to you on its own through the usb tree, just
let me know.

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. The USB
quirk was found by running usbcore.quirks=0db0:1902:b on the MSI Claw A8
before the entry went into the table. Every commit here compiles and the
series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths. I asked him
to rebase it onto this series and sent a sample diff on his thread.

Ana Veto raises a uevent when the MCU changes the mode by itself [2]. That
patch is independent of this series.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits. I ran Sashiko
against the version posted on Dec 3 and its findings are addressed here. I
have not run it against this revision.

[1] https://lore.kernel.org/all/20261205062637.84074-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261117132448.57489-1-green.koala2979@fastmail.com/

---
v2:
 - Rename apply to commit.
 - Keep the requested RGB state in driver memory instead of reading it
   back from the LED class.
 - Drop the brightness_set_blocking change.
 - Retry a failed resync three times and refuse mode writes while one is
   running.
 - Serialize the RGB read against writes under rom_mutex.
 - Restore rgb_enabled after a reset.
 - Close the suspend gate before the work items are cancelled.
 - Track pending RGB updates with a generation counter and refuse a
   commit while one is queued.
 - Return -EAGAIN from the commit file and the two mode attributes when
   the MCU cannot take the write.
 - Document every attribute the driver exposes and add an F: line to
   MAINTAINERS.
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/

Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
  Docs/ABI: Add ABI documentation for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 249 +++++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 418 ++++++++++++++----
 drivers/usb/core/quirks.c                     |   6 +
 4 files changed, 576 insertions(+), 98 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi


base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.56.1

