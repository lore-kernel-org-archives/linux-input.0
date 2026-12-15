Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319162;
	b=Q1Hr9AQZ0VfhwR6dABc3etvNegqtd+BjTc5Z/DbJEJ8SodqiGOYTgf+CI6ccXXoWXVRR
	 ZfaVtftDoBzfb8YQfc0ovDnwKuAlhbv803aOTUjbT6EZeL2weEC/9cLBgTsMjUsQqsyyi
	 SksZKIscPZdQvgzRGM+IJaO1qMWoppLew7iSwccIsNenI2tNt9yglkb2qLuAJ1Oau6Ru0
	 Xjkw9oncv1roS1PMOXfO5a2oS3woM4KknEc4rCUJ38Ignt4aHyrmoDDLczHwdUPGC6anS
	 ahB3lWfdbDpyBRKuVW4BiBwF2bZOsmEHluubC/mVkrFa2S0xjnjiui7DmhZRIXuYv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Date:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OYPrmHnWcLUQkV/AEqV8l4n0FT8IOfsdxFiu04Qvjhk=;
	b=Odx3ijKyEPnjWWAhB0bCGqKtDCv3QyYdjUo8Cne/2UItV9cn8B6Fbf2NhPgUcvlbpNjY
	 H1oNjd6AVJW0tN6xUrAEH/Z8ra0rX8F6PvNeMf5LKRjG+7o4lASPtkAxMLDEPwlQimhzv
	 yRFHpEXcdQhKhicVOLAAjnE5A2Uah25OKrdFQ5hcLwOU07N+yH3eBqBHGi+h2Ok9JW+gp
	 SkpuKllnm+tmwPXeM/EUim0mCbX8ICaal/f+I1MvIFS/uWBNUEfLXuNPuSMRhHuyjXUiB
	 NZQIoozJZ11tfzeG7sOtcl+/F6jNARTTNwc0I//Z0t2ZeFJ2pfg1EuPAuUU32eBSjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lCBljCEf;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1227F606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 07:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1227F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lCBljCEf
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 716EB240101
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:19:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797319160;
	bh=OYPrmHnWcLUQkV/AEqV8l4n0FT8IOfsdxFiu04Qvjhk=;
	h=Message-ID:Subject:From:To:Date:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:From;
	b=lCBljCEf7+RIgcKBjW3EEsROQXr4+ETlB2uBHyGSQhIVfq6JxSUI0CdYLIOK6q0VZ
	 bRh7i7WznhzR8kLBrPnO7COI93EaHgb/0gduuJCfWtQ+c42J+4Efu/tDrRkNvcB9uO
	 FFtnbR5pVflRw6U1ywWVE0sY5r4EAojqj45pA0JWz8ltgIZ87zXiB17CcheIdlMC/j
	 PkGyNvsTJ0HzpP+AQ0ZH5IfGI7AaZUJpg4aSLhUfkKpPNXBGZK4fOOTUHV2mZmvIdk
	 jEJYLXpQje2uGqBOCy6yOotfqxvMrFjMYxOkGCU0I08z0v3S96yKWv7bJGLtcRjIyz
	 jZKifsFUy3aKg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jpT200z36z9rxB
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 08:19:20 +0100 (CET)
Message-ID: <f7efd57159d9ea79fd526d8a0465e648ba6c1547.camel@posteo.de>
Subject: [BUG] elan_i2c: Elan TrackPoint present but capability bit 7 not
 set on some boots (ThinkPad T490s)
From: Fabian Grote <fbngrt@posteo.de>
To: linux-input@vger.kernel.org
Date: Tue, 15 Dec 2026 07:19:20 +0000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I filed this in bugzilla:

  https://bugzilla.kernel.org/show_bug.cgi?id=3D222427

Short version: on a Lenovo ThinkPad T490s the Elan touchpad sometimes
reports
capabilities[0] =3D 0x10 (bit 7 "trackpoint present" clear) at boot, so
psmouse/elantech sets has_trackpoint =3D false. elantech_create_smbus()
then
does not add the "elan,trackpoint" property, elan_i2c never creates the
"Elan TrackPoint" input device, and incoming 0x5E/0x5F trackpoint
reports are
dropped with:

  elan_i2c 7-0015: received a trackpoint report while no trackpoint
device has been created. Please report upstream.

The TrackPoint still sends reports in that state, and on a later boot
the same
hardware and firmware report capabilities[0] =3D 0x90 and the TrackPoint
works:

  input: Elan TrackPoint as /devices/pci0000:00/0000:00:1f.4/i2c-7/7-
0015/input/input31

The state is not tied to the boot type or to the power source: of the
last 17
boots, 6 reported 0x10 and 11 reported 0x90, with both AC and battery
starts in
either group. Within a boot the capability block is read twice (first
from
initrd, then after i801_smbus is up) and both reads always agreed, so
this is
not a single corrupt transfer. In the 0x10 state psmouse/elantech also
never
logs "input: ETPS/2 Elantech TrackPoint", so the same bit gates the
PS/2 and
the SMBus path. A full power drain (EC reset) appeared to restore 0x90
on the
next boot once; I am verifying whether that reproduces.

Full analysis, logs from both states and the open questions (quirk vs.
lazy
device creation vs. firmware bug) are in the bug report.

I am happy to test patches if someone wants to try a change.

Thanks,
Fabian
