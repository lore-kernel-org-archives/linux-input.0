Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987388;
	b=41LQf6k5Ojf7PiTJMk+LOeWodRr5LaYsHay6D5H92T8O3NC6MudNLAEIDeYfhPWBi9r4
	 VJWy3LPqQmM1cNlnuEdr23q6/HGzgiKZAuYVdfjrPlOZbHPuSEQjzKvOMbIrz5b/laep2
	 wE0PyBo0uWf2ZMNb0VkglxbxPq2UP3bbi078+P+UEPnxvUI/lYU87zjj79EsU/BMt8EGZ
	 U4qfrdAXor4YmhZwtxenMMJROaDTJGoBsKhvaK3ARdwYXBhvgQQXXms1PD9QpF0HmHR7h
	 kntj36mQhARJ5n4aKjKeuTb8qvVFYxOwtkacYmhS4DfiRNkMPNPGLotAvHIuNNkBnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987388;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=WZ1JGSCVz1MU128+Za0zoGWyO0abYUViU6Un9ZVJbx8=;
	b=y8OxHRkVleozJge2zYnnICuuWRluxel8yY0sThwXzDIonlEiOKIu6Olqn0hb9830LCd4
	 /bdNpDsL/R98Qtjx7dVvbJCqX4zFSYfTo/7eddBg4z+UpeT070hAWBkC6pUXiKouB+9FX
	 1o5JU2mwGG1wVb/+GDVTCReyM/D6sBPktkgl3dmQMfLAPF5eiAnOOwSI6Cb2RAj0tAbSc
	 NLONRysFm6cAfVL9xSib3sl65R1iK0QgdD2t4F5iUd2NV+TU8o4iBz7GJ3QEOzTp8gX+K
	 4Ay1ER4Pv2b+lheVHuCHv2HIF2wK+JDNj4O6Efuiys97SRPW9EARAYuq3dA80Cup4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5hk2GxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7638A606A31A;
	Wed, 23 Dec 2026 00:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5hk2GxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1901F000D9;
	Wed, 23 Dec 2026 00:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987388;
	bh=WZ1JGSCVz1MU128+Za0zoGWyO0abYUViU6Un9ZVJbx8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=R5hk2GxPDlG1LSPVjnuE+B2OMZInNF3iJWBnVw4KLoDCJMykyEOF4z7jy3KnW5Vzz
	 7/SwE/Cnbcl/dPjRP5bmV2SxtfPqDoMWi4epKhZGzbg/hzLzA+kG4/Sv5p2xToOcTf
	 sbn98fkQ6G91lZixA/seo5yniGcsQ8juN3bvJty6ktDSQwGgK6xyNzoTM87XhoOM10
	 Wt4KGmp+NvU7eoQ04FVfjUdV0WSyyCVE971avR0nu212JpMfQkRz7lITElLD5ZK+bl
	 lCQRPZTlefnaFN4UJHrOCTzcW7c9qQE6IlpaiynJvE5jTkDfT6Xa3FGPgtRz00jBW/
	 GK80YO38NdVag==
Content-Type: multipart/mixed; boundary="===============0130223123962456422=="
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c08b875e83f755684ef18a0b606382dc093e186e2cafe5cddc9777df3318562f@mail.kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-19-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-19-dae7bfb60e48@kernel.org>
Subject: Re: [PATCH 19/20] selftests/hid: test a device event on a refused report descriptor
From: bot+bpf-ci@kernel.org
To: bentiss@kernel.org,jikos@kernel.org,ast@kernel.org,shuah@kernel.org
Cc: yfzhang23@stu.pku.edu.cn,rhkrqnwk98@gmail.com,xmei5@asu.edu,yassine.ouamer@proton.me,linux-kernel@vger.kernel.org,linux-input@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,bentiss@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 00:56:26 +0000 (UTC)

--===============0130223123962456422==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/hid: test a device event on a refused report descriptor

TL;DR: Commit message only: it cites a fix, "HID: bpf: don't allocate an empty
device event buffer", that isn't in the history. Should it name 4a962ec1da2d
instead?

> selftests/hid: test a device event on a refused report descriptor
>
> Create a uhid device whose report descriptor the HID core refuses,
> attach a struct_ops with both a report descriptor fixup that makes it
> valid and a hid_device_event hook, then inject one event: the program
> must see it and be able to change it. Without "HID: bpf: don't
> allocate an empty device event buffer", this oopses in
> dispatch_hid_bpf_device_event().
>
> The device only starts once the fixup is attached, so the uhid events
> are listened to after the programs are loaded.
>
> Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
> Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>

The commit message refers to a fix named "HID: bpf: don't allocate an empty
device event buffer", but no commit with that subject appears in the
history leading to this one.

The "if (!alloc_size) return 0;" guard in hid_bpf_allocate_event_data(), and
the "if (!event_data) return data;" check in
dispatch_hid_bpf_device_event(), are added by 4a962ec1da2d ("HID: bpf:
protect the device event buffer with hdev->bpf.srcu").

Should the message name that commit instead, so the prerequisite can be
found?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210592659
--===============0130223123962456422==--
