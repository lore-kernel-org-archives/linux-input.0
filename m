Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102940;
	b=cNOau6rR/rV+xcNJn1Ax08+ZZ0xsCh2L4RTGDbTtUTV68uvg4PRlDiGGLIhk76z3WSLg
	 cRaPJZ5BlaNRmy7RK5JYWJ0GVN+K1aElsYM+YI2PMWzKa7FMpNAYzaB5MEUHogmJL2RHG
	 JtQ+vlcsI+hNZlxAeMI/q5BkkGCpVOYW+5LTmPREhO6gvUtewuKIAzlYEC/BechQf4hBT
	 v4kP10/OSTATtw5qOS4dPW7z5uSCfp1HLx+BLvgoQuyhEHPrVEJzvB3rjCPSzT0A5JIUj
	 Zu77PD25i1x/oR57PRN9h5Ys4yMOLxtxrCeySFNXvDXV3qxwHUbqDWfSQmsaEkfhWeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=2JTm//n0CxuZvgc1+wKjRgyjk/TvMUNqs5XujQbIczM=;
	b=FeiCh66co1+1EQG6GvfXyOIf8mwv5UqxBkycgqkyoo7uhNWvYl5XC2gwCNdK3G+1f/IA
	 2mml/hlD/lIHW72xrgnUFFnZ2QD8smgjgF/raR65Rz0ADjDWHhdd7+Flv/cvhxy+5612n
	 maDQOKe/fGB8laGqQLc+HWkI6wug7MZYHFMR12oNlsjSUjRnfo2t2AhvdLnUVF9qwO3ld
	 f4kWKDAiYLkNR77P3BzxMXni/pabgC3yqaeJMsrfGPhNxnxw6DeKpwWp2dmWOgvo4VBs0
	 1FRbjnY+7tl4YMQFHGaUuKoWmBGSHoCIk3I7mZd/XEwFupdbDVxUTyVkYWRQZioWWaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcr2gsdB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C250C606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 19:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C250C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcr2gsdB
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1668231a12.3
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 11:15:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102938; cv=none;
        d=google.com; s=arc-20260327;
        b=pb6og5eSWpIAlyZDvr0n9941bYQdgdo0Mbrd5ShNyVlNrLwcPBwY7m/ry9ALugqKmX
         0ba0s1DHPAXOzqYeG2XFiGb5yoR01v0MVWmBvdTON1h7GaSdTp/wCmG0fu2G3KedHlgj
         3C4/d0Gdu5blzjGzR5z+RMFfB5Rsa4+Oo0L7LuPs9D2q7nqfWl5sOlgmPTTqxWZId6WO
         yO/LdjUvJpBfLKd7LITWXFLZYNjP9jcj9KJei24LmVnWIX4uzloKEyjIYPjP8/3tsZLC
         wwd0/x+dnLLrGssJ5yK90Q8wov6r2dnvN+kuCSprh0IJwePatTROiW78ivFtG2uvm6s2
         eb2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2JTm//n0CxuZvgc1+wKjRgyjk/TvMUNqs5XujQbIczM=;
        fh=QBRj4p4k3geAuvF2WSiVLGKXZmHqCuQAf/1wieg5t1c=;
        b=oyG1Y7HC4ZvJLdz38Rq7hEFCfECaOMcIMstO/a82Mk2a1deq8F5oHKnGp0TtAGs/4d
         rMFXzMhNIxx7kPFfvbzSDhnn968gRhvs2/kP74F5BSLP0KXVSstsTtxYxA88Y850Yvkc
         5STIcMT0JHse2LH2QxhR+uREU6YYFZMTYRr6YKwaoBcvO4y+868GT+ls9lGqbv3d7LYf
         Y1VFkd1wBQsnsznEXIpv9Z9SW4afxDg264zU/XqHmhjUUmq9rrjZt5yvlftfE/PvbpFW
         ee/ElCW8zgbWfe4TYkIiGxX3N4PGKL45x/mxO/0XU95pC3KWFS+hwoGgNxbo9pWl9GKX
         2JkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102938; x=1797707738; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2JTm//n0CxuZvgc1+wKjRgyjk/TvMUNqs5XujQbIczM=;
        b=rcr2gsdBb6S7Qi7ndB2EuSyocy/022AqPF2XQUxFCQOuRD9IilzufmRy/E11coKgzi
         o378J7HVexjio4ZSLHPvSWah7KjGTV70rYA/MXvNTaLknGYx7IgUKiJXgWgcEYcPvNBh
         tfO5DkRGBpo959IUEtAroSnz+/kEFo/Dhw3L6w7vllOFmo1Z4jJ/YKBIJEdoHk9U04EO
         jhshen823FEz6rCTOLqV3ARiDJbFrs0Rg/pmOqw8kgEFXHSw0+iGafoDsiz6s4tsQoeI
         UBhdxh5BanvAY7bYzyrLVMvFCAl09R69R3R7mE1x9DzM2IA+ctuz29mT+CJSXSKwBAVX
         hC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102938; x=1797707738;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JTm//n0CxuZvgc1+wKjRgyjk/TvMUNqs5XujQbIczM=;
        b=NoCkZUQ2qUIniHg6h4WMEjrdqzwPL9DuFaI+nvea+QBKt3hepbmJqu0FsJ4g0r1Prm
         EkToi2yEjKYY9TjbSjw0b3tP+AulBpN0nrTmWPYTuIay1Bu8Uwl5elrwBujxGH+57qaH
         jZTlh8mMf+bNzK4xlpjjl3brBTanZpP2rnyzbw082FERANNgUzjt3Zsy1Eih8tzEBkxN
         9BYKkQaFkXET78PLyfctWcFRsOXjI7VI4nhRXKmg6BrE3oLOvFd+ytjwACqmdzfpCtJs
         uuKrSiLGfGpPXnSM3ZSI2JFozSvVdrMcVkGK30Nt8Rk23FmuBMVN0wSbcGfOrKIaSV+t
         6eKA==
X-Gm-Message-State: AB4q+uGHNRvd8wXT1rDb2E/ZTBJWU6+XrRSlHygcRHpJ/V4Y3QjccH07
	83eunVEwbE59wr3FOSZX+gwLzobQf+hdOmj0JR0I1rPFnLvQHS0ccM9XfGflyVS4yrrEX+S4qjg
	VSnW/EBq9f28z+Ce5TLQykjb2CmdC4YIBJPSUZhs=
X-Gm-Gg: AZFdTZf9XGhR9XD3zs2UWB8F6uWtZLCvKyQLJdcjIkKSe+Md+p28HMiZEf8/WL5utwr
	jwzjCix5aAblp2depaJ83tzoND3ZaHRz3Gaj1q9vDCV27+i+F/Pn2LzAss48ypad0lpXuXzEUW3
	+YHDKvi0TDe1EtMtvvTiGNW30aMSBUWIkOdAq6weihPW8xcuiVdygJdonTtUBuRsC35iCWKbGA6
	4Tkto6CQMxZmPWtdcUrsRa9vO2eKvLnwODUtEhIdOKiK9m1rRs5Th5wWkwO/4v0mDYcYjAjrJqB
	ecqPzjWon1CHwk2q4Calk5qdINWp7oDwjDfiT3D49fiM6/usqTgpr3bnpueI5UD/wqVzairVwFn
	7LEfySJQsfKJUIGWWvrFRtdsvzqWpjvVcboAhU37osIo+J89XiS+IRi+obNMiKUn6Q1w=
X-Received: by 2002:a05:6402:5018:b0:6ba:92c3:ff04 with SMTP id
 4fb4d7f45d1cf-6c3c67893aamr787092a12.26.1797102938019; Sat, 12 Dec 2026
 11:15:38 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yilang Han <yilanghan11@gmail.com>
Date: Sat, 12 Dec 2026 11:15:26 -0800
X-Gm-Features: Aa3M54pSFUJa-P6LzD37u5DzN2pe65A0KZQmtjqsjwiyoJPG8HdF0HFP3X9oYrU
Message-ID: <CAG-+-_ShN7eZZHi_J=cfEYJcsYo8hinpFCUc8gCLCZMRbEDVDw@mail.gmail.com>
Subject: HID: multitouch: Sensel 2c2f:002e (ThinkPad X9-14 Gen 1) click does
 not release until finger lifts
To: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On a Lenovo ThinkPad X9-14 Gen 1 (21QA0037US) with a Sensel haptic
touchpad, a physical click-and-drag gets stuck: after pressing, easing
off the pressure does not release BTN_LEFT until I lift my finger
completely. Maybe I'm just not used to it, but I'm certain this didn't
happen on my 15-inch X9.

Setup
- Fedora 45, kernel 7.3.8-300.fc45.x86_64, CONFIG_HID_HAPTIC=y
- Touchpad: SNSL002E:00 2C2F:002E (i2c-hid), bound to hid-multitouch
- System firmware per fwupd: 0.1.24 (0.1.25 is available; its changelog
  does not mention the touchpad)
- libinput-utils 1.32.0; sway-wm is the compositor

What I found
- I'm pretty sure the same behaviour occurred on the default clean
Windows install.
- It does NOT occur in the BIOS setup menu (pretty interesting).
- It does NOT occur when booting with hid.ignore_special_drivers=1
  (hid-generic; I lose gestures and two-finger scrolling).
- Reading feature reports via HIDIOCGFEATURE:
    normal boot (hid-multitouch):        report 4 (Input Mode) = 0x03,
                                         report 6 = 0x00
    hid.ignore_special_drivers=1:        report 4 (Input Mode) = 0x00,
                                         report 6 = 0x00
  So the pad appears to handle the click correctly in mouse mode and
  not in touchpad mode.
- dmesg at boot shows:
    hid-multitouch 0018:2C2F:002E.0001: Returned feature report did
not match the request
- evtest shows no ABS_PRESSURE or ABS_MT_PRESSURE; properties are
INPUT_PROP_POINTER and INPUT_PROP_BUTTONPAD only.
- hid-feature list shows the only haptic control is "Intensity"
  (0-100, report 11); I found no click-force or release-threshold
  setting.
- libinput's pressure-pad quirks list Sensel 2c2f:0033 and 2c2f:0034
  (Dell) but not 002e. Adding INPUT_PROP_PRESSUREPAD for 002e via a
  local override did not change the behaviour.
- libinput debug-events: BTN_LEFT released arrives only about 0.5 s
  before the finger lifts.

Questions:
1. Is this a known issue for Sensel pads in touchpad mode, and is the
   release threshold something the host can configure?
2. Should the "feature report did not match" message concern me?
3. Is there anything else you would like me to capture?

I can run further tests (feature reports, hidraw dumps, a different
kernel etc etc).

Thanks,
Yilang Han
