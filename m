Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CCB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=dn0XcjNN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdBlq-0001iL-PW; Mon, 14 Dec 2026 14:31:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xdBlo-0001hl-4V; Mon, 14 Dec 2026 14:31:36 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xdBll-0002JV-2q; Mon, 14 Dec 2026 14:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797276680; bh=HewSKvW1f1WkY2QAjsA5GTCc1J51EvEu8xephBz8ZrA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=dn0XcjNNxnGgw5tI4eUQGRzs3ahqbfhLVE7l/JV2zYOfF5ZdYS0fJEJYj6MyXBX1j
 +MRZKvEncaxFky/ZN6Svvb3aqI80afYjfFL+VnAgf5PHqcOVleIp3Xou/vY4+SSAR5
 J5/TgbHYCN0rZ6BaadHaO+br3pXAFBM8qumTGGi1olAASfD+kp74tUma3Z8BXuVYn5
 w0i29/ZEx0PNjXSgNgiGwlioQAdgBFCp5XPW1XJ0jUrosICZQTNfVWqxgtQUjTi2em
 k/5gut1HCH56W/XWOXgTkTOBNVN5afsVcRC+tmnv5AXu4J+kFRCOJlE+lh3eOzjpuH
 cWvwXu8hODdGg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E0A461EFA26;
 Mon, 14 Dec 2026 22:31:20 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id C7779478935;
 Mon, 14 Dec 2026 22:31:20 +0300 (MSK)
Message-ID: <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
Date: Mon, 14 Dec 2026 22:31:20 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>,
 qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, richard.henderson@linaro.org, 
 peter.maydell@linaro.org
References: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 21:46, Abdallah Mohamed Fathi Saber Afifi wrote:
...
> Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose code is
> still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB and UQXTNT
> on 64-bit source elements use
> 
>      #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)
> 
> do_sat_bhs() takes int64_t, so a uint64_t input >= 2^63 becomes negative and
> saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb_vec,
> unsigned umin) is correct, so the bug only shows when TCG calls the helper. On
> my arm64 host that happens above 512 bits, so the instructions are wrong at
> 1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correct.

This feels like a somewhat niche thing, no?
I don't know what all these instructions does really.  And at the first sight,
the change looks completely innocent and not a candidate for stable at all...
until one reads your comment above.

> I found this through Highway's demote_test (DemoteTo u64 -> u32/u16 on its SVE2
> target). With Debian trixie's qemu-user 1:10.0.13+ds-0+deb13u1, it fails at
> 1024 and 2048 bits; with 11.1.4 it passes. With 10.0.13 at 1024 bits, UQXTNB
> and UQXTNT of 0x8000000000000000 and 0xffffffffffffffff both give 0x00000000,
> where they should give 0xffffffff. 0x7fffffffffffffff is correct.
> target/arm/tcg/sve_helper.c is byte-identical in v10.0.13 and v10.0.16, so
> 10.0.16 should behave the same. I haven't run 10.0.16 itself.
> 
> On v10.0.16, the two commits apply cleanly in order; only the line offsets
> change. I haven't built or tested the result.

The result builds but I haven't tested it either.

So, Richard, Peter, what do you think about this 63b2c8de7139 commit?

FWIW, unfortunately debian does not have 10.0.16 still, - a queue with 3 releases are
pending review from the debian release team.  Debian bugs #1149847 #1152521 #1156799.

Thanks,

/mjt

