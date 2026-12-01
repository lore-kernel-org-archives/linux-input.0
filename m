Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126964;
	b=p+1PREiBVMId13F07QQzst6x/z+9sV70BTbupG2ZksC/eJF4fwl66+1+28sO/A5QYtDs
	 jZREml4wTKXnU4o+QyPd/zLbNR8/mHyySj5qUkiF7iLU/xUfHf3U8NJAO++rOX+iLy3pY
	 4rtgjCu5ui2KNcUv8pqHLFw7sijgxN2E9vHEX3pbj+lZVzOkFobmis7DFKMWdVar7TLu6
	 1DVJa9vr1oT7ibLhAlOpBKkANROddqIwl5hFu+Qv7b/Jj6zFm5ssFP8zJJPBqjLEN6xyX
	 GJ8m5Z386Vm84hbAVGd4HB8tzkM6jiy5qcSSns+xKWdrAIW1ndBszfKs9qK8vxncaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126964;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=9DZKxmjU44R7XkO/jqFH0hitPrmjgv+2f4jlcSsButc=;
	b=eV3h+mHqqH7AJtccJ7aWp4oNyEEvanpJu73CRSXe8buuQ2prgtl2hUW+3EHOY0E+XBVx
	 jBOYULokKp333Gv5lERIUOET6XXqX5PgWnkTZeqXZgsHyTpb73cjzfI1FnQRSQx0xGlBG
	 3a2ZpJAsQb2ta8R8VVyPpCXrcz2D7CspzUgBX2ui7dTvz9nzl5LqB4zs2NgiKOA6ypxmw
	 H+8l4LePSTQpa2DR2r5gwTrbH+i8mQ/K98Scroj9oxaZa4GCpxrvFuJG3GiBfR1KPUhS4
	 phsQwmT1YSXLT182W+NPvzfQgw8p7/6yZ3Mm4u91cZRJp6eSEN0ZknQVU2uzGyZDNGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuGwJ4Vm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D9F606A31A;
	Tue,  1 Dec 2026 12:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuGwJ4Vm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6611F000C1;
	Tue,  1 Dec 2026 12:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126963;
	bh=9DZKxmjU44R7XkO/jqFH0hitPrmjgv+2f4jlcSsButc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KuGwJ4VmHRFJMBUzzdOhOShfA5wyqRo0BjFxIh4Kxo+yDA11i1XyxsuRCY4t/hrG1
	 Nj3IUKUlwKSRLq385KGqRJoZ0a6iKcI1oAW+eysEGc7jM4AzixN+KUqGaJaL6aF8f7
	 8bzfeb9VQSwb/mvRkHZd2sP4GEQpXugEk7pG3ykihvwbNOXeNwY2uir+plaTK3NMPa
	 eJtWBpSQglLKSEdEPDMiVb9bpYl3vo7sWNcJ8LZACCHVuPM3iscn7phU442yL2D7ch
	 n4Gky3+XJ7FKfQdScuYHeJ+HHGi5WTzhynNhjneeILr1t2Vnu7u8C8W4Uxn4Zw/RFP
	 6IS3S04AOuRpw==
Date: Tue, 1 Dec 2026 13:09:20 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jason Lee <jay@ruby.im>
cc: =?ISO-8859-15?Q?Filipe_La=EDns?= <lains@riseup.net>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH] HID: logitech-dj: Silently drop the G602 vendor report
In-Reply-To: <20261030-hid-logitech-dj-report-log-v1-1-11e33ba05106@ruby.im>
Message-ID: <o0or44s2-9786-r66s-6rq3-q1r4740p282n@xreary.bet>
References: <20261030-hid-logitech-dj-report-log-v1-1-11e33ba05106@ruby.im>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 30 Oct 2026, Jason Lee via B4 Relay wrote:

> From: Jason Lee <jay@ruby.im>
> 
> Since the G602 receiver (046d:c537) was added, every mouse click logs
> (as logitech-djreceiver 0003:046D:C537.000A):
> 
>   Unexpected input report number 128
> 
> One user counted 2353 of these lines in a single boot, and the bug has
> been reported against kernels from 5.10 to 6.16. Some users blacklist
> hid_logitech_dj just to get rid of them.
> 
> Report 0x80 is a vendor report in the receiver's report descriptor.
> logi_dj_recv_forward_input_report() can only forward reports up to
> REPORT_TYPE_RFREPORT_LAST, because it uses the report number as a bit
> in reports_supported. Nothing in the driver needs this report, and
> logi_dj_raw_event() returns false afterwards, so HID core still
> handles it on the receiver.
> 
> Hans de Goede suggested in 2021 that the driver should recognise this
> report and silently discard it. Do that, and keep the error for any
> other unexpected report number.
> 
> Fixes: e400071a805d ("HID: logitech-dj: add the G602 receiver")
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=215796
> Link: https://lore.kernel.org/lkml/cb14d9fb-9928-4c62-a087-b1a54202d65a@redhat.com/
> Suggested-by: Hans de Goede <hansg@kernel.org>
> Signed-off-by: Jason Lee <jay@ruby.im>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

