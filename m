Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F89606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=MrQ44wKD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbE9d-0005y5-Oc; Wed, 09 Dec 2026 04:40:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbE9a-0005xq-6C
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:40:03 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbE9W-0005z5-Ll
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:40:01 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B99dkgi009854
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 9 Dec 2026 18:39:46 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=Vj15/F03uOzaTR42M+RG+lK4+qCNqxbMi+KwFbAf+Ms=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796809186; v=1;
 b=MrQ44wKD7e4t4RgmcO2YvxyvFG5aXn00hJhaC+1SqMaHlem5ovmIfDzI3/c1b1Bm
 Gutp8eCQ3vC66C8ghpp0wz0X2zN6Iy3AoDvSN8V5+FM3blZf6ZQZ3Na6DcO4AAbF
 7eDVc7ztLa4Mdm9pqZ+9GvWRQxx5f83MDwYj3eM2/5BcD+Z+rDoWviaZw/bebOT0
 8MOEBm8FQ9qqAELo3wbKMKeMna8NJipzw10COtA1dyMVwLgMAvyC2irueYnpgxma
 ZIpGWhNMBchvehLTT7NdIUcKFt6EOz3Wxy1N3ynyYexJX183470VTHumqcqwI5LG
 BQvx7GPlMy1z8xM6B1YEEw==
Message-ID: <fac99b34-c0f1-48aa-a998-17520e878441@rsg.ci.i.u-tokyo.ac.jp>
Date: Wed, 9 Dec 2026 18:39:45 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] net: Check EAGAIN instead of EWOULDBLOCK in
 net_socket_send()
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Peter Maydell <peter.maydell@linaro.org>
References: <20261208153541.89661-1-philmd@oss.qualcomm.com>
 <20261208153541.89661-4-philmd@oss.qualcomm.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261208153541.89661-4-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/09 0:35, Philippe Mathieu-Daudé wrote:
> On Win32, WSAEWOULDBLOCK is mapped to EAGAIN, so the EWOULDBLOCK
> test fails on a would-block recv() and the connection is closed.
> Check EAGAIN instead. POSIX is unchanged, as the two values are equal.

Apparently, POSIX doesn't guarantee that they are equal either:

 > [EAGAIN]
 >     Resource unavailable, try again
 >     (may be the same value as [EWOULDBLOCK]).

 > [EWOULDBLOCK]
 >     Operation would block (may be the same value as [EAGAIN]).

https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/errno.h.html

Regards,
Akihiko Odaki

> 
> Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   net/socket.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/socket.c b/net/socket.c
> index eb0fc4e404b1..fb449eca5338 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -162,7 +162,7 @@ static void net_socket_send(void *opaque)
>   
>       size = recv(s->fd, buf1, sizeof(buf1), 0);
>       if (size < 0) {
> -        if (errno != EWOULDBLOCK) {
> +        if (errno != EAGAIN) {
>               goto eoc;
>           }
>           return;


