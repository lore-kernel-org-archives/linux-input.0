Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636378;
	b=J2e4YHBGAIDAMVJscdl4OZmu1+VsDdZNPw0HdfKt951KVI1dqr5RDSLxYlLbLDiEAD93
	 DNh94XZzmf0xYKGp1QuwVfmEO3WwszsbgwIjLUZziCPaev8qocHP541vRqcLg+630+Gun
	 fn4vEqu9cmhIyhcDQItKxsg1WX4ugsrvh5smCWSLMhyTEwVc+dwNRoGRy9Y1jK63iYYnY
	 GqDxhYszCnBp68j4V/0dSk+MIKc6ZDIqXUooU5sT9LLJlm7XWclSa++Br/7j33kVXnx8W
	 rDLVwpgWPAQAGNHBQTsG1SaI0E6gL7a5IccsomNSn5Es0/mYWY+YBjmgM1Ce6hw2Row==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V+YQePKHE0DmwoVS2BlHQ4Vi0NkYQMSvz+BrM5IDUvc=;
	b=YOan/uvj1v42o4Zawk7DhewI0DCe+96PrvV0kZBd7iAw8MUBwIDgdz/+eg+zuD1NLXkV
	 ACbVMEf1nTgjYVQYBqWKPIViUrDT0Uwy3r1LQXn8VUZnHC31n3LTGi0Exo/dd982yoITu
	 OyTNPfb+Hza0O7HQAycJ/GfgoSz2iXICwzzt2It9kPru0SA/AcpsSE+oXL9CLfrCM1sCo
	 sp3fgFnvPUgV4FTOINe9axdcW932fjt8BtOzuSAxaz4j5gOMU0fIHrSRvwAKsExNKcQkn
	 EYa36GduOMAAdrJjykAZ21FfSKqe5u9rY/0+7D+RVHzRSmfTOhyx/mRZhsmdhyDU/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnISVriI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FF8606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 09:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnISVriI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A231F00936;
	Mon,  7 Dec 2026 09:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636378;
	bh=V+YQePKHE0DmwoVS2BlHQ4Vi0NkYQMSvz+BrM5IDUvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UnISVriIResNiUExghDwgU+EARdGZYycd4q1L5z6av3CLLUNeUbaWyulCHdtPATdq
	 5YYqxv6ZX3Jc5I3qlbix+fA5eeAYhv4E7S8nABXuuheZagKKWtqcrqzCb0z18tpT1E
	 GLYnSuIPZ4Dr/+o9LXiZRbuDTefiCzIoQ5HD01zmdGD3cYMXVvFLm9z4WzfFcpTO2/
	 5ytwmd2Tkuc/LJ3PlyZdvtl84qqxcpJmB/pWs1dtNZd/iZzNfU+jpbboodZQptjyZ2
	 Nj0nRx9TMJKFsDfvBMBvqcPBZFWL2igGly73F93w6SLjKthcO8xo6JtEMeDBISM8SN
	 Q68PZ6WfYs4pg==
Message-ID: <sashiko-outbox-253714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table
 handling and related
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
References: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:39:37 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] i2c-hid: acpi-prp0001: missing Fixes trailer for fd7c67d05fb6
- [Low] i2c-hid: acpi-prp0001: commit log omits technical rationale for
  change
--

commit 1816832c2074e4a35ea6568d7b5a2c5f3f473270
Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

> i2c-hid: acpi-prp0001: Fix the OF ID table handling and related
>
> The driver has a messy approach on how to handle enumeration on
> ACPI based platforms via OF ID table. First of all, the of_match_ptr()
> is a cargo cult which is not needed. Sashiko was even right in the
> assumption to drop it completely but the author went with a comment
> to shut Sashiko up with unclear reason why. Moreover, the header
> inclusion section is a mess, which needs to be fixed in order to
> have ACPI and device property APIs available. Fix all this here.

[Severity: Low]
Could the commit message explain the concrete bug being fixed instead of
referencing prior review commentary?

acpi_driver_match_device() calls acpi_of_match_device() even when
CONFIG_OF is disabled, so wrapping .of_match_table in of_match_ptr()
leaves it NULL on CONFIG_OF=3Dn kernels and breaks PRP0001 matching when
"hid-over-i2c" is not the first compatible string.

>
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[Severity: Low]
This fixes broken CONFIG_OF=3Dn ACPI PRP0001 matching introduced when the
driver was added.  Should this include:

  Fixes: fd7c67d05fb6 ("HID: i2c-hid: Refactor _DSM helper and add i2c-hid-=
acpi-prp0001 driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207092912.3667=
738-1-andriy.shevchenko@linux.intel.com?part=3D1
