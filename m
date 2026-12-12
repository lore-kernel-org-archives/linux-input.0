Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113412;
	b=La2hvCq01tVzri4LUsAIRpVid3uLT9qTxaodYCQX4B3PIIr8zYXPqo5rqiJVXpTJ0XnO
	 OctTynHeib5xIK5X1tRthLIYFlvkkeKy8kURZ7K0eD5FzKAbX6U8+NvVj8w/3z7lWPo7u
	 NszSWQAWRP5LuOZfa8vlNAOBWF7Qe3+y5dLh+EJZsB1IieX/8bvGzmIe1EaagDonwwnwa
	 i+ojixSYY8bztohktmq2N2lxi5O8e8VzmOaaSRjfrO3i5wu13ihanmbN8KaMtk1dQiraY
	 qnASboR1Co8wJlN+eyyafNk9lsLOT1+LzC+lGRc/fsqALgJTqWcsL40QAbaXxvvosgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=efsN+9btkE1eFa3s6OthEAjlHY3G82oNFQhFEVrTiGs=;
	b=JOR/HkJKB5/B21NuTjX9YJwAO8yH+s378x2y4ofinMqJOM2CW+fP+JYtN4idsrxnHAf3
	 v9Ahu/aOK46FtWaDxCXHSwYdBuBbMKt3NStg/uplL1L8vXaO1D4mFxP+DzrkvB0ZwTjPU
	 bo/XEzZwuyOvA0ZH0n6HIu8gSgiUC5tGhJ95zrfqLLzYsa5KkcWfk7+ZRrjocGhhgY1vu
	 nXKjVZJTcPHmpHXiXRVEn0dCajF7VSIPANt5+upKqRLXUjG/RyXMqvX9N0bO0RWT1KFfR
	 UZcBIBRnOR2qp7q1LSNmGIFgB5LYe4FsTb/vt9ZxyMck3R5nCdd/jMkAJDzhdQc/zWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSStY20a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B726A606A31A;
	Sat, 12 Dec 2026 22:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSStY20a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A4A1F01562;
	Sat, 12 Dec 2026 22:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113412;
	bh=efsN+9btkE1eFa3s6OthEAjlHY3G82oNFQhFEVrTiGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YSStY20adFJFCYBZ5kFjggPh88NXNRFQGPRV2TAOpQh6X0VzEBPmAfRww3Ci+BGvg
	 U7LwOINi1Tbwt5rmj2JqcLA6sXzgBd8oNaA7CpuuBwgJqtI61GMRH2pABbeGN5Hnru
	 EVw4Mw6EFJSkT3QVRADZ1R/aUhFsUCBXsON4jGMaRTJwHlvqaQbHDbhMfTyEfXcG6j
	 DHpEMhZRN7OVBIoey9u9GdI+PkK0ZZbqSYnZ7w+I1d7FthIJwXH5X1mGQ5n87EQwK9
	 lQdYGptifreyfsNPetBqb9kryNOk6zSNuCzeWYgmNnl+ECn46FuI8u143Np7gB+TdG
	 FM5YGmE4KihXw==
Message-ID: <sashiko-outbox-266067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/16] HID: ft260: fix sysfs store failure notice for
 big numbers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-6-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-6-michael.zaidman@gmail.com>
Content-Type: text/plain; charset=utf-8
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
Date: Sat, 12 Dec 2026 22:10:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: ft260: missing Fixes trailer for sysfs store and endianness
  fixes
--

commit f53444f4857cc4cb4cd7f993274990d71a7632c9
Author: Michael Zaidman <michael.zaidman@gmail.com>

> HID: ft260: fix sysfs store failure notice for big numbers
>
> FT260_ATTR_STORE returned the feature-report transfer length from
> ft260_hid_feature_report_set() instead of the sysfs write size. For
> values like 1000, userspace writes more bytes than the HID report
> length, so the VFS retries the remainder and reports "Invalid argument"
> even though the attribute was applied correctly:
>
>   $ echo 1000 > .../clock
>   bash: line 1: echo: write error: Invalid argument
>   $ cat .../clock
>   1000
>
> Return count when the feature report succeeds, so the full write is
> consumed, and the error when it fails.
>
> Parse a 16-bit attribute, such as clock, into a u16 and convert it with
> cpu_to_le16(), because the report field is little endian. Before, the
> value was parsed straight into the __le16 field, which is wrong on a
> big-endian CPU.
>
> Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

[Severity: Low]
Both the sysfs store return value bug and the missing cpu_to_le16()
conversion in FT260_ATTR_STORE go back to the original driver commit.
Should this include:

  Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D5
