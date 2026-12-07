Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBEB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NQaqSIjV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaqc-00089S-1r; Mon, 07 Dec 2026 10:41:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaqa-00089D-Fv
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:41:48 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaqY-0002at-JO
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:41:48 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so17713387b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:41:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658105; cv=none;
 d=google.com; s=arc-20260327;
 b=Ijs/HOXTxWk55rtnr0BSGWdDBe7u3+d4/yHmWKMjYgsMUBeLBNvO+TRpfB4tb3CRH/
 /TRMnzbZo/Z56ieRE3k3NvYiCjhHaiIxk431zmpH92BwwA4ESrxZuQrBcbny+47BuqDm
 DLIEDsIkIOtTD4750OtyIyCOMGkqNrJ5WXzC+C22Wo9nGLgHmiKh8y2hlYNyyKZjhclm
 0p8iMtMQrimqxEoEnvmLRpsIpWRz7f1+J8+jOwpIl/3hVJR2GJ2+Sq1LYZh9dWwinufu
 RmbU6A19QuzVpa6LHTrbGf5BZi1h44kPihgu9so3yqAxRZihkzYzBiXxQl99jH9Vjejc
 cQjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gY9WOm9fa6Qno26gaxaSpmCMDRdBVmlAHrs3jPk6M/Y=;
 fh=/ZXD4isjfrHGRb2cszBnkljl/nBuYe5HHHB9okHzSW0=;
 b=Gvl50ioICWwLe39tXUc1e8DEP5IKoNLAP4YUMFKOrg2B/1q2tpUnnq+t6C8zjHZ27m
 oYrWPQYzwbzXGu3kkh5b66X1RvpDgTqrkNwf0WLvmjkru1JorMrTE8yXbnFoWplFmxbM
 +JjXKEKOxhDbvWYbldYXpGS7W05oR7cl0dMCkVhDN/F7ePToC/8Pt/LP5pG1KGe/q2Yk
 0zRlrTnftR//tm24mGOj9pTFg//smBUqUmhzU5+7t/mSy6K4iGOMwA0bdsTGSr3gu3Cj
 mdBuKVvuHjlNsFJG1lzCiq9rKdcQmvatRmnaDbuRjwVrgB+der1k+BL/9bTtGGysVeaW
 lS7Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658105; x=1797262905; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gY9WOm9fa6Qno26gaxaSpmCMDRdBVmlAHrs3jPk6M/Y=;
 b=NQaqSIjVWsUjPURrhABlUZjrfqd5IdAH8oh1s5NgAaYYmI4Jz03DFZC3zyy7p7sNyC
 Kvdw3VqcBEtv2gTpYS5TmRUOBEj/eea1XQKqZRIHK9AiYwIcyT0Mt8c4tMdyTw2HMX9w
 gtpQyzHgh3GL013Bsx2Y2/oO2vka9KUDjqSOYkJWmnYFYY7NF4IWlEZDA0RZtq4VGPqU
 /gtU49ZTVn5x8GL0tFA3rd7lMZ/MqGiea6il9atk3KSgzxmAY2KBEMDwEG6F0SgTzBa7
 Dy+8jqrenDYiJp5in9zBaXxqyQUnxgp7TxAEpECLPw+bPGoytQZcn1i32H9pG6QLDhYe
 eTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658105; x=1797262905;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gY9WOm9fa6Qno26gaxaSpmCMDRdBVmlAHrs3jPk6M/Y=;
 b=CcOkiS5shJ8TnKipRwEn1E6jYT3ruVQGnXZGtJE7NqqV+2vjt/gMSnuECPZrFCkdlZ
 QV8YcCUzzi48NewyCDH3ZZ/y0L6Q9VmvMC/1X9LsLKktFKg3B8BcW40O8F1b3nUvJtHO
 svr5K/YhAIYRAwD56gzOKh0YiP4E0Ej1vP5ByCQlqobUjHhies/qWfeYLvj/dgTLzk/A
 VtqEzK3Je5NUt3goT5o2/GJ+OXgPBOUXQ2jrIWwZk8TxTELgvDbRRy4I8IEGgegId/hB
 qO0Y8lIeoS7P/I2699THon/Il/7WuITCXx4dfq8iqWpKZRmiBIVQV2j4C5gqnzRH/T3u
 DnXQ==
X-Gm-Message-State: AB4q+uF4lIiUXzsxYJAwqSv8PAaGjKuJVszOSU/pC6YVQA+a7dgDlBDy
 oxLkTavOijC6ukK9/xbnubK3J5Vu8RaVgpbRQ1wQAkx3rWO1W1oN/+4/d5SsPf8lhD+8k2sYvoh
 Hs5jziM6VO2z2LQCr0mR1VTXWIRDJSotSZVGyDMPdfuFbigy8EbLT
X-Gm-Gg: AZFdTZdDmN6hm4t6IxBaN85SZs3glpBWZSoNe2cdoXfR3HsqWKfOhF9PEfWm40z7G8y
 bmFd3yswTNHIrasBTGNaI1sjG/LYzdrDjS5f4RWxWkZZPV80P/WreuR1ffMV7YdC5FXME+cHHQM
 1jcSbCXRv6t+rkkEghe/5cKMt7G1OKhH2wLVqQmk67hMsZIeOMaMJNtzEsph0f5vyP3zLzEXxOz
 3/txgkwFsppRekHIZCUyeQ4wG2f7B8RRFBRBapLQ/VrgDP33wgHUvt5eQKU4wvvgA2g+sNmbrQy
 H9oQeCXjxJsUNBf8crwnhDhTDDkKrK+Hetnkn0XDx/7/fXSXNZ3NmoEno6slsuRLHP+td8kwXm7
 K5RgsLAH5/QFpXylvNQUnqL+cJev/4FXvNNRZr3D50zRHj+WLCg4fiQy8PHEPcBrLPWSzdC2PNL
 v81RiM5qx6FlfWygmQ/lJa
X-Received: by 2002:a05:690c:9688:b0:8b0:a4c4:1b16 with SMTP id
 00721157ae682-8b659dad96dmr49898787b3.1.1796658105035; Mon, 07 Dec 2026
 07:41:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
In-Reply-To: <20261119183939.3421111-1-peter.maydell@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:41:33 +0000
X-Gm-Features: Aa3M54ozdK9bFaDyHj-gXIvtpcp1yvtUMskbyuLht4iufEVO0E28uqHom8fzYEs
Message-ID: <CAFEAcA_-PXtaZ5nP1nKs-Xqxg_AHD57LhogZ_J222O4J3wFWdg@mail.gmail.com>
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping for code review?

thanks
-- PMM

On Thu, 19 Nov 2026 at 18:39, Peter Maydell <peter.maydell@linaro.org> wrote:
>
> In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
> error, we continue in the function to call net_fill_rstate() with a
> negative size.  Before commit e9e0a5854b6dc, this was harmless, as
> the loop in net_fill_rstate() would not execute, so it did nothing
> and returned.  However, in that commit we added an assertion that
> when the loop has finished it has completed handling of all the data
> and the size is now zero.  That assert will fire if we get
> EWOULDBLOCK and pass a negative size into net_fill_rstate().
>
> The code as it stands today has this flow of execution because
> originally net_fill_rstate() was inline inside net_socket_send(), and
> so it was perhaps a bit more obvious that it would do nothing for a
> negative size value.  However, now it's out-of-line it's definitely
> confusing to call it in the error case.  Return early instead.
>
> This fixes a bug where using -netdev socket for real world workloads
> tends to cause QEMU to hit this assertion. This bug has been present
> in the code for a decade, but recent changes to io_uring code in QEMU
> in the 10.2 timeframe seem to have made it more likely to occur.
>
> The same problem also exists in net_stream_data_send(), though this
> one hasn't been observed to cause problems in the wild.
>
> Thanks to Alistair Bayley for tracking down the cause of this bug and
> suggesting the fix, and to Travis Frisinger for providing a
> standalone test that triggers the assertion.
>
> Cc: qemu-stable@nongnu.org
> Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net_fill_rstate()")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
> Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> These functions could usefully be simplified to remove the gotos,
> but for this bugfix for stable and for 11.2 let's just do the
> simple direct change.
> ---
>  net/socket.c      | 4 +++-
>  net/stream_data.c | 1 +
>  2 files changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/net/socket.c b/net/socket.c
> index 1ad03fc9d45..eb0fc4e404b 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
>
>      size = recv(s->fd, buf1, sizeof(buf1), 0);
>      if (size < 0) {
> -        if (errno != EWOULDBLOCK)
> +        if (errno != EWOULDBLOCK) {
>              goto eoc;
> +        }
> +        return;
>      } else if (size == 0) {
>          /* end of connection */
>      eoc:
> diff --git a/net/stream_data.c b/net/stream_data.c
> index 73b45da9fe3..5dd766cb8cb 100644
> --- a/net/stream_data.c
> +++ b/net/stream_data.c
> @@ -101,6 +101,7 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCondition condition,
>          if (errno != EWOULDBLOCK) {
>              goto eoc;
>          }
> +        return G_SOURCE_CONTINUE;
>      } else if (size == 0) {
>          /* end of connection */
>      eoc:
> --
> 2.43.0

