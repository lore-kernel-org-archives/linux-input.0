Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297005;
	b=j4L2UkKdjUOmshJxDQEuzizEKpfQMoOnQ8hUSxYebR66jQe6XK2Z7rEkmC6RWqaZHSLJ
	 RO98eiHnSEDJv7ENbyEPiYsk8Nih8ThakRzVW3/dtxcEpgJbp3/nv9c373mbqDSuVYJbR
	 PdT+G3OG1OsqMKQztwWXL1VTc0gGx79gE1kjsXTiZsdGnd2GKTmFsaf77c9aQFjPzE5No
	 wT/aCtNEAXJZIlXWb8aWreDeNxRrumJfGbzoA0kQ9qSYu7StvycwTYXCH9hPoCH6lXTqO
	 wEJWAAuiZnXhuGSbWe3KbrojYgPJzBg1ugWS4Q+2wBfZk85z6Gchq/ciUbMHo8MtWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297005;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w8cWRgB4+n8XIfM7c9Ulr0LFUEYe2FlbumerUQe0rUo=;
	b=YKM6w+WhsYkasaoP6J7reMTWe7246qWVXGIEHx5AfTwfiBhQhrvS4s3ma+BPrpFbjkod
	 b2h6m08ayiZUWO2vszjsOZNi/m453RJ0R86L3EhOPS2fEJEzD6tmCnbPnXz2zuttuSR4t
	 +9esv60gYFrJWh/qCynJZx94ff2LhjphvwY3Tw/r0tKYAT/fCqqgnsrMHsinX8OxrS+S1
	 KsLHNwFHLIFgGP9ZGJYGpwvXuwIE193fV2htoOr51H3k2QsoVHb+eKo4McnInkmkkGXQM
	 h4L2kIQIyQ5mW4IK/5O2Fc3jP1g5c7t9iIuxhR3DOZsfKJjNalvN9jaO5YFGnhLFX8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=wzV247ec;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2A4606A32A;
	Sat, 26 Dec 2026 14:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2A4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=wzV247ec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798296993;
	bh=w8cWRgB4+n8XIfM7c9Ulr0LFUEYe2FlbumerUQe0rUo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=wzV247ecpGy7pCH6W1baZWoNHOXmv8cTgaSBeCywqDg2INQpXAJkH3Doi4ZRQfkJ6
	 hHv38uZyktQhPBDRXQ6ePaWJN3o4dnIM0nEvgzAhvR2QHSk8LOBYDe/61tSWIxQ/Is
	 TtbsXzPDcE1cQYCVqBN2jfRHxslaIu+DNfr7KdoA=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E1E97A22; Sat, 26 Dec 2026 22:56:30 +0800
X-QQ-mid: xmsmtpt1798296990tnlou1s05
Message-ID: <tencent_8A48C2FFB0119D12F37A2EAE59EF62114708@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5Q0zt4vu2FmsZgEVeZLAj9CN0x3TAIDRNmWZS2OORoPjs/R/y68
	 /QXtEuQIlXTdzs8ONuOI2bTtVLB3ZTOKKGOdTyHHPa1WarBTXB9rT3BJlXvlItpve8YBL1ccrPwM
	 w1YnYDYbrmiao5bYeZ/VDKV5hSvfiuap/zshGz08on5KtY5JE4HTe0pZYsySAoopxGZ82rqKfI8f
	 MTiAZYq5cHwNxo24FXQKmWc846opMPpzpNDpunve/fG74CqkBH3fomWPEA/WxccjMQSPMQN2n56X
	 imkjFrSpCPiSwI1EWRTn+zFoZ8CnVoiyz1wX9bfFHbldnOC0PGeDD28o6VDgSV0dzzCkRgxuixfG
	 KOPb4rpHDuw4TIJT+ZowsMWKjWUEld8zXDq+APA0IoHT1uY+P+uz/XZXCghEpbfcYJLMZ/sOKXId
	 XJ6o4QIy+vC4uozR7L5Sr4vXhktdSxZ8A/d9S2kOrtttS6rnLM7fzkYE3uT4R6hFjdclkpvz2JUx
	 giROmsRI9yX4aT057YEA58mlBdG6I8wsZNh4HgvbcOhv+CyYJuLDPVOpwAEWNj1Z0xFKHPDWiIaz
	 YXx2y/BrAnBDUXAbaxConUKMPG2a1EzBsWCLV2TZbHykZF0nLumXnShDTmw+lyDAbb0SuTlblHPr
	 3gtkfyniiVsubHV/bLb1l+pxPYgyQxUhrZZ9v3E2RiTGtAfctKXSfJ9X3/qyXb/0wJD5BoUIhmA0
	 U8FG3ssiLpbJ7bUh4i2AguF6bT/9BoWGjpFZCxGr5aHI6yjuPOIG/pUbmtKc1exTMzAdMIGvQGlg
	 lKIimNHJEK7RZhRgqPX1GXzMRxOWCBXp1NyMU282y5w6IH2RlLP8VCxmJ+VgeEv1TsTwDXmwQDcX
	 oTcMhn4nsdxzRZKMrQzXaHuKoqN1TkJlHCEUvgPmuG51DteVwGiDn7PTijbj9iyovyfUQEa1s/Mw
	 yM38nUZPUTafDjjh8OEBvAyM1FV1WoQTWfbOL9LTxWwjtn2ul/bucUnBlPuibIu7Gma7mybPyiVo
	 BB4DigZubFqG6lGgkkrcy71GKq7W/KIrnUmgT/sDeIaOIafzdMzSSSeV1CJ260+Hec1VOazg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
Sender: pnut@vip.qq.com
X-OQ-MSGID: <5b6bb58334a470b5242812f75df79677@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
    Mark Brown <broonie@kernel.org>,
    Sebastian Reichel <sebastian.reichel@collabora.com>,
    Lee Jones <lee@kernel.org>, linux-spi@vger.kernel.org,
    linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
    linux-input@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt
 during system suspend
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
 <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de>
 <avUGEQhSKlko0Fm9@google.com>
 <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
Date: Sat, 26 Dec 2026 22:56:14 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Jakob,

I tested the spi-rockchip.c draft in your November 20 reply on a
Cool Pi CM5 GenBook (RK3588, RK806 on SPI2). Both kernels used the
same Armbian-based 7.3.10 tree with the Inno USB2 v5 series, DT and
config apart from the release suffix. The only source change was
your controller draft (resulting blob 504068b15c184).

I used RTC wake from s2idle (freeze). Without the draft, all four
cycles failed to read RK806 IRQ status on resume. The trace showed
4, 3, 3 and 3 failed reads respectively. Each logged three messages.

  spi_master spi2: Failed to power device: -13
  spi_master spi2: noqueue transfer failed
  rk8xx-spi spi2.0: Failed to read IRQ status: -13

All 13 reads fell between resume_device_irqs() and the outer
pm_runtime_enable() for the SPI controller, a 0.79-1.04 ms window.

With the draft there were no such errors in four matched cycles.
In each cycle both four-byte transfers completed and read_irq_data()
returned 0 while runtime PM was still disabled (depth 1). The IRQ
thread dispatched a nested IRQ and returned IRQ_HANDLED in all four
cycles. In two of them the thread returned after the outer enable.

The controller returned to autosuspend with zero usage after resume
and again after a follow-up read. I also saw one get and one put on
both pm_test=devices and pm_test=platform unwind paths.

In each set three cycles started with SPI runtime-suspended, but
sugov traffic woke it before the regular suspend callback. The fourth
started with a verified SPI read. This leaves the fully idle case and
a physical power-button press untested. Deep sleep is on hold pending
SMMUv3 system PM support for PCIe on this board.

An independent verifier ran a fifth s2idle cycle with the draft.
Across my four matched cycles and that fifth cycle, the counts for
the three messages above were 0/0/0. In the fifth cycle,
read_irq_data() returned 0 just 35 us before the outer
pm_runtime_enable(). The verifier also ran pm_test=devices and
pm_test=platform back to back. Both completed with balanced runtime
PM references and none of the three errors.

These results apply only to the November 20 draft. I did not test
patches 2 and 3 of v1 or a formal v2 in this comparison.

Tool assistance: Antigravity CLI (Gemini Neon) coordinated the plan.
OpenAI Codex (GPT-6) automated the tests, analyzed traces and drafted
this reply. A separate Antigravity CLI (Gemini Neon) session completed
independent blind verification of the SPI results.

