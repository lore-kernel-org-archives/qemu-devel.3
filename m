Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390D3606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KLLGrMxE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyLA-0006xD-N1; Mon, 30 Nov 2026 05:10:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXyL3-0006qD-Jp
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:10:27 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXyL1-0003Z5-1l
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:10:24 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so12071151d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033419; cv=none;
 d=google.com; s=arc-20260327;
 b=hEIl1raXxTlo6JbxnRYZZ6Z6F56dtbsub7QKBRNAyT3oxEVeiEZKin58S9XqRpZSiO
 Tk7RQJ8+V1sgIH+fKaBO+2sXpwp/MF40+X7K19TNwuyG0+ygQAmdfvPkFyhEkIxsuhyx
 IV6/ulZO8uXlIfKY1rV55S7RYuRw/w9wAm9LdYS2t0J4mH8iEkhqD1MYz8Va9kV937/U
 W6KroOJ23+n54sBouKYeMUKV9jLS8xnmyU8t03uiplcRIwHtq51/YM7L43W1SlzuUaqS
 /3juEo1usrLOjsbwAYGBDU8XTgicgsHRSY2ClYEFEhGIwNZaYzejM0yDFdUpuuug5Db8
 yXpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 fh=Wf4ICpUZ6j2hkdSdOb17Kx+8mqX0qfBfQxOPlfOLGu0=;
 b=oj3A1dvUlQynSQYzCTA5hdxICCL27GGMXL+0r/VGri2Bdpi+VXo1/QMaNZ7dopGocO
 P4+2/9HVtLYCzj0tqFVGvf+iEerONxAWxfmKI3CgPEXsI9iBidkWUFlDil2JqKhNUSSF
 6SUvIjgjzoX2XvFElkPZsxwOSilKl3gfY+dCA1NJ98qzhLIWqM7+h7Bwbh+U7oMZc8iE
 08jf0A31P+QU3o6h3iIlJ36zUsqPfOfhZAVM+tsSOyLC+5Q6/aPtjghM9ObIlFLhlhzD
 AMhepJsGn6AI8lg1tOKXUsDdi6ckpxV7BA7D98R329UGvJD/EFWkgEAhThrOocioiqUQ
 dMRA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796033419; x=1796638219; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 b=KLLGrMxEMaH7QqzM5555O00vJUh7l+VxNFHgGJ7b0yuKUSUVHfZXyddGJXDp0qlPWt
 UI8cE4zWyfg9W91P7tUJo0Rdu350RS9xsePxw101IfPqmwgXhN5gA+G2uU0TbI2wS+dM
 PJU1fdT6m6p8uZ/0hWv2efDWeYO+r4seZGrlefnLjmXs+vT3Y2V+eba42kBCeoItdoh6
 63mwfKzYw6wdJGRtkqNb2GFBWNUrJolgQ+BOX9vzIjy2XeBz68bL1DrDBPFbew74fXJu
 xBua29u/BtFgZDt5TOBQLbVEtzZhgnkcCyTxivi5/Q5eIrjb/ewyJtTf5nNuZxQE+4bW
 R7Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033419; x=1796638219;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 b=cLO/ECG7VCTd3D2kMAgZ8NbDdksaIiJBZpx6C3hvIV2dJgjtyL+98OhR3XC9zoR5sG
 +vWxNDd8hnQhYGw8FWG1khFZkaf+n43hS6M5DuDxkLTBKa21slTaPFNHSOWAo8iL5ZXI
 d4xSFBNqcfS7F3uxGMzz9iZLFX9fV8MDpnpxz27aYxO9vNmd+6H16o65fMPI6C+2iyzF
 ZItkkTuQBRDTvJs670+kjOeuPrA2NBjZJaEn54/nkKjnO07EsVHV9tvBn3yoLYtvjuul
 GhTgZi/ph+qX8QlO23qcAre12ifPc9HhD+55qFFJCiCXHVJEiyWgCAD6zjZ5grfpk/I6
 AGvA==
X-Gm-Message-State: APuU4Z+RvMoNAJj9R+k4cL3X38KAfr3mdBJ2CyMFqDvtlIJ8ms2anpMU
 cWDXTB1zT71jF771MCKeY+iekyT5Gfi2O8qsKZMk+GG79nV5GWvcqdLIVXYjz1L5SrykiUJiSaK
 7RtV04Jgmu6z+XvZFgzgXnKwFNzp5Hkj32SPJnEpY4w==
X-Gm-Gg: AZFdTZfDNKT8MXMCJRpuZm00kXrHHMeyZdDmvxJiAwNx2pGTQ2Jxxn9Ziar9vOt5VPq
 cI3i2DAKVMw6ztZNTwcbRRa/Z4jR4OLXO0QQtVHH3PW39MVvDcYboq0CfNtijXzMzdokVjr54Ag
 wZdH0XGtR/HPU3fSvCd2I4dTScwVjWTRJ9DK44bv3VxNzJ6Kccs77BNuqLCBg6wQq8Fr6GxmLkF
 aSvXm3PQ6iL6coX5XG2F+SfzzdICoi3t1RHMkMXG5aa7kRIAOaHGn46manuaT8jLN1NPruHjUEd
 JR9OkJrRqK5ckpt/TCBqmhbLG72qdZ5XjBSqrM8gW2HK1+F47RAEtft6BisM2yrIhR5FHYyQUTd
 GO481+tWXmUwKO4YSCveRg6XsGEwkcwSccCdZB620O+qVNptn0B282Jt0aqmEBS1BtlPdpH9bK+
 iNj/lJfjkY771pw6EOEFIa
X-Received: by 2002:a05:690e:190a:b0:67c:1b55:8b28 with SMTP id
 956f58d0204a3-67df441503fmr11935043d50.56.1796033419245; Mon, 30 Nov 2026
 02:10:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
In-Reply-To: <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 10:10:06 +0000
X-Gm-Features: Aa3M54ryMRNg7ykHtmh4s7Znevn-0eZFAaloVlAaZWVtBST38SqXngdIdYutKmI
Message-ID: <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: Frank Mehnert <frank.mehnert@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, alex.bennee@linaro.org, 
 Frank Mehnert <frank.mehnert@kernkonzept.com>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com> wrote=
:
>
> Since WFE may sleep on A-profile, a WFE executed outside an exclusive
> region halts the vCPU until an event arrives. Lock code commonly
> branches back to WFE after a failed store-exclusive, for example:
>
>   1: wfe
>      ldaxr  w1, [x0]
>      cbnz   w1, 1b
>      stxr   w2, w3, [x0]
>      cbnz   w2, 1b
>
> The store-exclusive clears exclusive_addr, so the following WFE sleeps.
> On hardware, the store by another PE that made the store-exclusive fail
> cleared the global monitor of this PE, and clearing the global monitor
> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
> completes immediately. QEMU does not model this, so with interrupts
> masked and no event stream the vCPU sleeps until another PE executes
> SEV, which such lock code never does.
>
> Set the Event Register when a store-exclusive fails, in both the
> AArch64 and the AArch32 translator. A failure for another reason causes
> a spurious wakeup, which the architecture permits.
>
> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
> ---
>  target/arm/tcg/translate-a64.c | 7 ++++++-
>  target/arm/tcg/translate.c     | 7 ++++++-
>  2 files changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a6=
4.c
> index 49472f7d97..45f3b3df03 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContext *s, =
int rd, int rt, int rt2,
>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val);
>      }
>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
> -    tcg_gen_br(done_label);
> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
>
>      gen_set_label(fail_label);
>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
> +    /*
> +     * A failing store-exclusive means the global monitor was cleared, w=
hich
> +     * generates a WFE wakeup event.
> +     */

We might add "Architecturally the wakeup event should have happened when
the store by the other CPU happened, but we do it here."

> +    gen_event_reg();
>      gen_set_label(done_label);
>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);

The architecture permits the global monitor to be cleared when a
StoreExcl() succeeds as well as when it fails. Given that gen_event_reg()
is just a byte-store, we could also unconditionally do it after the
done_label, to avoid the branching around. Not sure which is preferable.

>  }
> diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
> index 442c34ce84..2eef2ceef2 100644
> --- a/target/arm/tcg/translate.c
> +++ b/target/arm/tcg/translate.c
> @@ -2137,10 +2137,15 @@ static void gen_store_exclusive(DisasContext *s, =
int rd, int rt, int rt2,
>          tcg_gen_setcond_i32(TCG_COND_NE, t0, t0, t2);
>      }
>      tcg_gen_mov_i32(cpu_R[rd], t0);
> -    tcg_gen_br(done_label);
> +    tcg_gen_brcondi_i32(TCG_COND_EQ, t0, 0, done_label);
>
>      gen_set_label(fail_label);
>      tcg_gen_movi_i32(cpu_R[rd], 1);
> +    /*
> +     * A failing store-exclusive means the global monitor was cleared, w=
hich
> +     * generates a WFE wakeup event.
> +     */
> +    gen_event_reg();
>      gen_set_label(done_label);
>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
>  }
> --
> 2.55.0

-- PMM

