Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=RBm78NC8grMC3//LrfdiqDn0aYR0gVy7A+Iq5wtKCEHkRvvEq1aB7BmUVOQPtariWTvu
	 PU+s4rzgLUl86+88LZCZQcbfJeSOsbYeU+97m5ttfoZVYZAPot6Y7mUt3b7QNeNOc3Ir8
	 fZtEZDh71BMbb0bcR41DQrGT0iIFdPlfEN6ELFPW7MeuaCiu5bmBdwJPRcEyAQ+9J8t7E
	 NxITj/vDZRTlP2eDwgmsLDuqpuSbM7++3KxeEMnYUD1eQsM1zScayQ7DAFACMron5Vd2k
	 xSfYQBPiZPzIihuy39qivEm4k2JfXDSTNQkwZYo2kLLQpVd+HpjTl08r4Sm9PZ793BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F+iqd0HH8fWFys+2LP5w7Wkx2b6EXDxmJ4lAED07Zd0=;
	b=RUIgjbVBgCzC4OtktF7coVAGPhVfA6iU+TxwCTXleX8n6/lZUWwv+Ue4zBZjbGYWYmOS
	 Ro31gGfImOeeewACPQYh7jGZTrcxpoAubWTNESLppSylZktIF7BbnuGYZZ7OZfAzDagut
	 JWx3IeNyacuu2sKTqVVbySREF//YLL9EMCBmrNLtaUYOYvRCB+/ZE8pmwhoU9QKb95umu
	 woVQDDYiGRuegy8xLTYWDvOBcETEx0TY4UTUWFAf/iRAVQjwrsYwoBnkpkLZO+WtZgVM2
	 2NxxTdH73vMUifBHRfxF0XXcZPwsZSh8plSHQ6gvlHmsDP4rUWTzX1pQ8gGzc4PFFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+bK+NUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCA760A6F5B;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+bK+NUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B0E1F01D67;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=F+iqd0HH8fWFys+2LP5w7Wkx2b6EXDxmJ4lAED07Zd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S+bK+NUpWBcLJ9UNUcUCz/ekytr3hVc/UFGyTer1NHzsi99Rno+/0YpnNGgg2Bdjz
	 SawNJcn9Fb8Kuy0Q61scoCxXti8100ZgbC2fevPWw92vanERCrgAK+b4JCe2UQxmfx
	 629IXJTtGyDIMhGYThEYvfO8YsMEvkzQQdya43vwkDPtj57TvRlyX2VoGbi4xR1h7e
	 elAVRq+oDLtbDd56SlW+A4jKr0pC018RC2e1zfP6ApOOTsAI0AmmU5YSXfAfpwlYB9
	 Vi/35eqgvuw6f//bUTMyJxHJR9Xhw3tb7a2W8CJxDOLV4dZDf2leD4qctCMUEnDuUx
	 ZFYoSIuvJ5UZw==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH] Input: max8997-haptic: cancel work before releasing
 resources
Message-ID: <20261214-inescapable-rustling-aardvark-f73b65@quoll>
References: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:39 +0800, Hao Jiang wrote:
> max8997_haptic_remove() unregisters the input device, puts the regulator and
> frees the chip without cancelling chip->work first.  chip->work is normally
> cancelled by max8997_haptic_close(), which the input core calls when the last
> user closes the device.  If the input device was inhibited before the platform
> device is unbound, input_close_device() skips dev->close() entirely, so that
> cancel_work_sync() never runs.  A work item queued earlier by the ff-memless
> timer can still be running inside max8997_write_reg() when the chip and the
> regulator reference are released; when it resumes, it calls
> max8997_haptic_enable() and uses the freed regulator, which is a
> use-after-free.
> 
> The report below was captured on 7.4-rc6 with a synthetic MAX8997 MFD device
> model.  debugobjects reports that the work_struct was freed while active, and
> the KASAN stack names max8997_haptic_play_effect_work as the user of the freed
> regulator and max8997_haptic_remove() as the free path.
> 
> Call cancel_work_sync(&chip->work) after input_unregister_device() and before
> regulator_put() and kfree(chip).  input_unregister_device() removes the only
> source of new work items: evdev_cleanup() flushes the force-feedback effects
> through input_flush_device(), and input_ff_destroy() shuts the ff-memless
> timer down synchronously, so the cancel only has to wait for work queued
> before the unregistration.  The call cannot deadlock: the remove path does
> not hold chip->mutex, and the work item never re-queues itself.  On the
> normal close path the extra cancel is a no-op.
> 
> Fixes: 104594b01ce7 ("Input: add driver support for MAX8997-haptic")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y,
> CONFIG_DEBUG_OBJECTS=y, CONFIG_DEBUG_SHIRQ=y) with a synthetic MAX8997 MFD
> device model: without this change the use-after-free reproduces 3/3 times;
> with it the same sequence produces no KASAN report and no debugobjects
> warning (2/2 runs).  The same test makes a pre-existing teardown gap visible:
> because dev->close() is skipped, max8997_haptic_disable() never runs and
> regulator_put() warns with enable_count != 0 (drivers/regulator/core.c:2678).
> That is a separate issue on the inhibited-unbind path, not something this
> minimal change can address.  A reproducer is available privately on request.
> 
> [   15.981804] ODEBUG: free active (active state 0) object: 00000000ae7829de object type: work_struct hint: max8997_haptic_play_effect_work+0x0/0x360 [max8997_haptic]
> [   16.960344] BUG: KASAN: slab-use-after-free in regulator_enable+0x82/0xf0
> [   16.960365] Read of size 8 at addr ffff88800b883b90 by task kworker/1:1/42
> [   16.960423] Workqueue: events max8997_haptic_play_effect_work [max8997_haptic]
> ...
> [   16.960601]  regulator_enable+0x82/0xf0
> [   16.960691]  max8997_haptic_play_effect_work+0x2b5/0x360 [max8997_haptic]
> [   16.960774]  process_one_work+0x5a2/0xcf0
> ...
> [   16.961049] Allocated by task 82:
> [   16.961109]  create_regulator+0x82/0x250
> [   16.961135]  max8997_haptic_probe+0x28e/0x4a0 [max8997_haptic]
> ...
> [   16.961332] Freed by task 107:
> [   16.961396]  _regulator_put.part.0+0x46/0xa0
> [   16.961409]  regulator_put+0x2c/0x40
> [   16.961420]  max8997_haptic_remove+0x3f/0x80 [max8997_haptic]
> [   16.961446]  unbind_store+0xac/0xb0
> 
>  drivers/input/misc/max8997_haptic.c |    1 +
>  1 file changed, 1 insertion(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




