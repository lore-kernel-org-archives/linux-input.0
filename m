Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.65.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354090;
	b=h6j8I7BROhDsHVbZypW+vZ1wJ/EBV3kPlfblmigMd0EfV1XH1Hnfp3HhsT5mQV6NFNMZ
	 BMpTmLKp2/eB0hVpfzlU/oSd6suzVRb1KU5LFfA7qYQ8qR3GySrzUnAxfUc3C1LiSUAiI
	 oZyhjD8iZFcQoXR2pvj1sJFYXWMb4Nd+21oLxfoA9xs8vZvYg/fshIXps8GOj2lCbVWr0
	 dna4Cmjm25EV8P03JuTHdr6i+pKQEP4bGo4z0HC74VoWSCNxtEQr/eW2tYh9k+rZHbrDJ
	 KRMa6/usF1twDw6q/bTsyKtE/cL6EFUOGmSZi+aXticQGvdzGyo2qaXu93vocvTRewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354090;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ:X-Apple-Category-Label;
	bh=du8rnFebGE3Z8718DkyOXpkGOhaKaolKlu2cQgJSwfc=;
	b=1uXWDCSQ4603hmsFDwzWuT4z7xZzBVdOjvroYPPKW9zoNRCEJQBNmmTpHv/gVt62oh5F
	 VQy9prHM3lq3fGjBeCWHXc6hCmzCI34bQ0GH0Sk73T3q+NiNQgrZGhPBXWfxCW+YTw17X
	 gjT0Zg5NxtpcJ/k2oh7+EzxW3/yRAVZdrFAq0fHO1WHV+k2gPRAzut0mdyktE5U6e2Lia
	 p2TJL76L6mgSHWwNkbsypSisMhcizCcCJbH2j85EfufT00YavDEgCnhkw1uEb+zCn7Wd1
	 FJgs0X+5fhaMRkgpQ5hbrXTqxRLMzZoHdWWgW+NoKVySlcPl5l3orGZSHOD0gLBCR5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=hFV6DyJ2;
	arc=none smtp.remote-ip=57.103.65.250
Received: from outbound.pv.icloud.com (pv-2004f-snip4-10.eps.apple.com [57.103.65.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EE2606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=hFV6DyJ2
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-0 (Postfix) with ESMTPS id 4463518075C2;
	Tue, 15 Dec 2026 17:01:26 +0000 (UTC)
X-ICL-RepId: 01a27aa6-df12-7ba8-9d11-a1618f173d94
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797354089; x=1828890089; bh=du8rnFebGE3Z8718DkyOXpkGOhaKaolKlu2cQgJSwfc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=hFV6DyJ2J06j4mlmcdo9tm9+uO98d2TLzQoq1UTYj0AQz9pQAYw/z/UUR6P3VLWkw0ybAVaHzRZFy4YXDeF9P/p8S2CV44mt9aF6FWhH9wRXqPcl5loVUJ8TTBZ4k6rgbI5qzAUY6w09znyDa3zZCvQ75ccMJ5c6hLOFbVjyaaJ4sp1xf7cOhl0tJTIit5iKivVpkXPmmzrF99oQop1OcgRkhdnu7+Iuf3EdqwtGb0rGrBAtrQgWXN/ZI6LzTfP7nWT+QW4sRsX749/KhQGxQ5BkxuTbgKo2YZRBVDrt6GbIeXOfVaGylgXmzqcLMzGaplB2128OfZEpTxuAVTkp5g==
Received: from komputa (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-10-percent-0 (Postfix) with ESMTPSA id 81DB818075EF;
	Tue, 15 Dec 2026 17:01:24 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: aczubak@google.com,
	aer@tuxedocomputers.com,
	bentiss@kernel.org,
	ciro.pedrini@gmail.com,
	cmmazzo@icloud.com,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rydberg@bitmath.org
Subject: Re: On the hid-lamparray design
Date: Tue, 15 Dec 2026 11:01:23 -0600
Message-ID: <20261215170123.35860-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <071db323b22febc8f47119dca345a8400e1d2ddd.camel@rong.moe>
References: <071db323b22febc8f47119dca345a8400e1d2ddd.camel@rong.moe>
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
X-Authority-Info-Out: v=2.4 cv=SKjXx+vH c=1 sm=1 tr=0 ts=6b217267
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=0NB-3GSlFr1h2OzbEROb:22 a=NEAV23lmAAAA:8 a=vCvq732Bi2OKnoYuf3UA:9
X-Proofpoint-ORIG-GUID: qW44JYuOq4zIII2hLKVuX8VzxrMXVEhI
X-Proofpoint-GUID: qW44JYuOq4zIII2hLKVuX8VzxrMXVEhI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX/ywPIV6LcXgs
 /hh9Db+ReKWY/WOBMrc41XPhz2Op2p8S+FHj4so1psJWFw67ZaMU+H+HWvDpeb9BaqXDFuubaMT
 b9NsN7jekPLr8wCmxpc/Dtfp+AKWlvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX5xlmslLCbWyb
 OLC8brnunPIIsBMV3Rvny+GnuCf+CEo3gtu5VTebD9U2YyXoQjZKribP0P79ThgKSp8CzNdppYn
 7MjW3lmJwHit+JkFcHqsmdbrclyBXSwKyXdiBTLEP4h8yWOdjf9rz86CgKokEt3VVq9PPQJ0L7D
 SHQJixAlcEwPMNNv7OgCBsimiy3aXhsC9dwZmz5wwLsI8Hu1i26DB4Nwao8Rcn4BnaLyp4nyzrU
 a166LTR3CUUPh8rBrNUGMJ7LV8gMKLS57FLdDU8l6k+omzNnsnsgZt62RwaWX2piaTC6vgrLRJL
 7uNIeeF7KQEbjOFzusZ7+eghjT/me/Jg9qA6br+KrXjzttAkLVwZW8PCVWWnbQ=
X-JNJ: AAAAAAABKLRSk7KJirkiq9scEEDM7ui3Zg5z2nEyb7MOEzk9y+PfunE+k+AbzviUhVn+Jj
 /tsjug2E78gzKBRSwJ407NFXdUwgUDabt9b6KehDcsbcxuwKzOXZIZMh9La05qSvDtgU8V
 KM4s5WtjN9SvWYodCAMbvlgciiovV71AzSU1cpprwjPY2S6UR1k6u3iU3zT0mhNxIbFpKk
 9vfXqF79FcxK1yPaiZzmZ8g1u905BKYpD6RFpBMSPKwb5+2N3Y9OhtEpYmxt1fx7E8G9x7
 JgnArz+YfQjHDBEcEhRbaM4F1WjKMAeWYz9plsxI9zcPKCXiDy/W6H6BiFnyMxR4SObMYT
 +714w/FKbIwtxOLt35eJrPd6qPLHo7yEJaBk+RmYg7oLDDQ/8mee/nekcbKIvrmBsBc+8F
 3HrpTbZpaTJ5WppPYVyoLfRu/zRKX76WiWLgtC+yd2soVRYLjTpowOYy2+kY1uU2vOvDGP
 tgcf6AF3aupV79cprMSQpTL5sI8bN7wzC3QjmiNx/7MYnqSjeF8hIec7++StfDNndEKZkl
 H+v5OFlIBT1A3pJBTF2VPX/1JpfVcQbAIeBG22QrraZy/JDFVuaWf3WgpXeBnzlRYIAE+d
 PqUVmNbb2JOtffCRtKHNCXOqqP9R8Ai1IUvltiulfGSHPq/PlmddRW1pEoTh4okGjhRoqm
 VK+ScU+sEXm/Un2o1rItacvVUP5wF2C85/1xZBQU4fin4GY9GcoS+8HHUTV+ZRzFn4/s3t
 xwy1mzSbDgFC6kEn4LClhQmaMsBELvUNGnyiIpO85iWzeOXJAl10XIWyps93WkpChCM4Hr
 MO1nEwUN0eTvBrDCdqwDmpyqtHHZlpl+wXB+oa+bl+/vDi1B4r4hfzy2bRguIX9hS9lxhx
 nPtOumggsoxNq+DPDAktr8G1ogMP1R0D+7LZBXo+gJNlGiFpsrmjdzcT7GExpim06mU1l4
 ggSF3yRERavgSbAQq7SPX9PwXiAMMo3tk9Bs7ydL69lWPCNjt0Wf0lKUxtKWPqX4AW4OXX
 GBaRWVijKuuE0SD/wi5o7Ve2qwIsHCXOquAVbARxu2+2P6SA6suMrXcJTdgD7Gbsu4Nsip
 +yTOhuLdWHKG7UDmINH1ZKzVNbKQW3+01WAx7xmSfZl08HJFvz5dhlqp5MIUCfPyCWNFOL
 C2TPu7pjjQEx2MK9U73ZbHcO5tPYbyOpRLrlM8DRvLIinrDAKb9sRG8ZfM3JVfoC5hxOVp
 mq/9drmQ3+DJklfTokB8LkEORGJWYjvvae2oDMY7c6rf0fMmkzWQBtRZVF4Uud9PqWojNh
 RiQXGQm+ftELa844cxpMb9maU=
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi Rong,

On Mon, 14 Dec 2026 03:20:46 +0800, Rong Zhang wrote:
> It's not a big deal, as we can extend IS_INPUT_APPLICATION() ;-)

Thanks for publishing the branch. I tested it on my PT14-52T, and I
got the keyboard to work after two small fixes, but the ENE controller
still doesn't come up, even with IS_INPUT_APPLICATION() extended. The
fixes are here if you want to squash them in:
https://github.com/BoiledEggs18/linux/commits/lamparray-pt14-fixes

The keyboard was failing with "Invalid Lamp Count: 0". This is because
usbhid rounds GET_REPORT's wLength to the max packet size (23 -> 64),
and firmware stalls on anything that isn't the exact size. It happens
in hidraw too; HIDIOCGFEATURE works with a 23-byte buffer and gets
EPIPE with 64. So the first commit reads the attribute reports with
hid_hw_raw_request() instead, which replaces the hid_device_io_start()/
stop() pair. After that, all 81 lamps show up and work. The second
commit just moves the collected_lamps bitmap off the stack since it
was tripping -Wframe-larger-than at ~8 KiB.

For the ENE controller, I added HID_LAI_LAMP_ARRAY to
IS_INPUT_APPLICATION() and binded it again. It gets further, but the
device has no input or oupt reports, so hidinput_connect() ends up with
no inputs, unwinds through hidinput_disconnect(), and the LampArray gets
torn down right after it registers:

    lamparray1: Lamp Array Attributes: count=1, kind=5
    lamparray1: Lamp #0 Attributes: r=255, g=255, b=255, i=255, programmable=1
    lamparray1: Array Control: autonomous=1
    lamparray1: MCLED classdev #0 registered
    leds lamparray1-scene:rgb:lamp0: Setting an LED's brightness failed (-19)
    lamparray1: Array Control: autonomous=1
    hidraw7: I2C HID v1.00 Device [ENEK5130:00 0CF2:5130] on i2c-ENEK5130:00

Since LampArray is feature-only, what do you think about hooking it
from hid_connect()/hid_disconnect() in hid-core instead of from
hid-input? I can help write it if it sounds reasonable.

Another thing I noticed with the device:

It has two LampArray collections (report IDs 1-6 and 7-12), and the
second one gets dropped with 58 "Ignoring duplicated report" warnings
(one per usage, printed in decimal). How do you want to handle more
than one array per device? Multi-zone keyboards will hit the same thing.

I also noticed a few things in the snoop path while reading it that
I haven't tested yet: the range update clamps idx_end to lamp_count
instead of lamp_count - 1, the snoop path uses the multi/range/control
reports without checking they exist, and the array control error message
says "Range Update". There's also no suspend handling yet. I'll send
fixes for those once I've actually tested them.

Thanks,
Cristian Mazzotta
