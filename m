Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1917606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUGEjOzn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ceuDVbM7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xacj6-0005df-65; Mon, 07 Dec 2026 12:42:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xacis-0005d9-Ma
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:41:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xacim-000284-7h
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:41:55 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GV8Rs2226262
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 17:41:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RscF2xI9ao7mQfHP5klwprOcsHhWjUHhvKFoiprU/gc=; b=DUGEjOzneUsJNtkx
 PCFhSQjeqCK8rN/LO1ggd+/e3mfKb6SXNyniRnEzykBkqBqQhn3ExZ/8z6NqWNwr
 SJpqYhM+biWXdzS6MLlqIBnPpAotokcNpQRDajKgGEEiYmnVrE8ZNpFlIIl7WC8d
 kpu2FYiaP7Ab3l1TLaBUe2YZ59ucGhwuVsWGy1tiZN8+ySfs5bpfQpFLRwosfnhJ
 5P12usBAjc9k+tXgCVkIJEhIZEymkJODT61RVqYmFGhTJWU3vIbAhGZktwpT/ep5
 GIv095D/rLsK5DQHNXrKYEDkho1G5T46xwVaA2+WJsG+hokNcGAuKZDLZ+uVzWKF
 cFfteA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vs9te-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 17:41:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f3969a2a7so510626085a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 09:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796665310; x=1797270110; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RscF2xI9ao7mQfHP5klwprOcsHhWjUHhvKFoiprU/gc=;
 b=ceuDVbM7cQLsrZ9oSof27vNuUrlaTrPyCg2/W8Gib3+I4ndjNZjdphKhFz7u0aSStN
 3Zm6P+5tOy0dsiI67jLMvIJqL+xBVSIfms4qmkLmyoka/GFCkJnHwNNZ46bKjQYJJOrW
 XEIx/+t6IFxAE1pOzghCQnZlkwUrFhUDJCadOcMvPguLh0HZ8SyvZ+KT1X4/oiPwSta1
 LQS5uFrv+y3dcrD2JzhIz65sFil9IRg8xBy56cPVREaV5SQcuNjf5iY5fmJiQpmi1AKf
 7cw6OxkhLaB6J3m0adibSqX0AaYwI5oDDcOKzu3eU44lUnsHNo6FqEVWWs9y4qu301w4
 uomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796665310; x=1797270110;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RscF2xI9ao7mQfHP5klwprOcsHhWjUHhvKFoiprU/gc=;
 b=ZAd0TpVdVQZ1WbyIFCDb3d848vTZdWR3TvhGC6i44opZZkUIaezVtBDz+B4og6WS3A
 gUb1Wcno1JDLjZtw5qmUkny9/33YALZCGFcbJFY8mwj/eXE31/jxmQbhww/mpDZqVHyB
 L0QtDbNpVFs1+rTtc/FZDFPmuprRfkp2JIt/Hx/OML+DLoJR8+gf4fFt7B1omEmYNiL4
 GthjPz1tVi8lfDkUcOavxMKck8Bbgp0Ip+Ldy0NFoaElFneCgfN6VQAFkVEQ26UtDAVM
 Igj/smpZ2v/ZlVbQQ2StNcjLMIfLZwwDWtLUHb3cQ9sdpuODDaxAZdnzN4NUTbC+oA2M
 ZRHA==
X-Forwarded-Encrypted: i=1;
 AL+hErGuj+GfL/sco7uXpTolFG8YjazsTHqUfl7xbisyV+5YVR1dD3qmf5AyBBfvrcTBN99AspqBlleuhvee@nongnu.org
X-Gm-Message-State: APuU4Z8VAs1jc1OSdMLsVR0dOs+zRjJjToI3qv6LClzLnuU2Da6DjkDT
 Yqi5LC1uUrqgmtugZPAt3K/iRtdacrtkElB0TOq3e90+9p1lbAH9EIXHqQp20OJOpkYyYr1OOrn
 vMmyCkniHzy3W2v6IKycKIMnkBRgqaeGkR7b+Nv3Z8xnEZT5BWnkNIm6uiw==
X-Gm-Gg: AZFdTZfDgjVSdVfDeM6RZnzW5gq49kqyCTWa5G9Q4K/3hQkXRF6fvE+HReNjye/LbXN
 fI7AOPXmhW/TpZyiMIZanEorzcsIm2+Yl3eP+thRPg6/IyGiEmlWsD8tp1PykDBHDYd/5h2kEie
 X9hL+IAqrvF8HxG8jUbzh/ZV2NEG+NOILC/wAgReYXGb13S2s+uhofATlGmmQf6NNlj1pmXFiHC
 tVWel7O9yLdUakUCGat/ULudFAieZFZzVVh3dUTyaTz+nscDdad0mLzPi8e2V/d3m2zNlRQVm1F
 M/s0tFMeb9eWKjOaTIIfG0LcfEPkrq9z6v/dOZqMPH4bg3pLXeqAgm/qJR3trYBQ1SQ4KxWaU5n
 FgLw+Pyt+cH7OTD2l4EgDyO8srKJClULPFTryJlgrRAPZiafJWI7Cv6t3Ru6L9tVkTguMqmvAd6
 SgUXehCA==
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id
 af79cd13be357-94a827e24b0mr1654944685a.14.1796665309687; 
 Mon, 07 Dec 2026 09:41:49 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id
 af79cd13be357-94a827e24b0mr1654939485a.14.1796665309075; 
 Mon, 07 Dec 2026 09:41:49 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06baf5fdsm4457475e9.2.2026.12.07.09.41.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 09:41:48 -0800 (PST)
Message-ID: <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:41:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261119183939.3421111-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16efde cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=Cuq4ydBa8VmQMqUig1gA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=Fg1AiH1G6rFz08G2ETeA:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXyTLPmyvFp5fl
 UyeKhNDxkCfOPwvy2rJvdKQ3ENfS5vN1kZCMcCgyFV3LCe6kbZRaUskQVA6hI96ybWHiobqf+fS
 WcGdB7JFnZzi9Fp6Us11uUGmwmECAMHRcmt/dnQ3DqIzbqWsmH+eaoUY7zlbmgV8mmCwM1yQIDq
 F5DsPt3mB959e3V8zqbidKQau//+L8QQ6Z2ujqeRhyGz1+a+aQFs3F9utCyHitYJyJtUme8geb/
 zkCQi1c65aSquyKMbdX2/AqjeGi5nFie/1ykcRT5BYGpB9JiLpldl7gpIzrg4TNmUAWDATEiKLH
 GqGeXNFvItbrIlkv3hbGgt9BQs9bt0MgfdZMGzxcrFBEd2a2ZeLGqk5U6nAy4Yd+8SMR7JCpVO6
 oNw/4oV9nyCO2aZ7Qlal+/XirPbIFZmLgEmqTq8a01QBz2VlAC/ZHqIkcHJi+SRq4s2lsFtRIYJ
 A31kcS6QcwU2dZTZfbA==
X-Proofpoint-GUID: IATedx77GiospEqjfiNxnVkAdmJpwXfg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX9ZgEAbzWAabR
 gs2tJhdHVeaeBxmAqdbE9teogZGlWo8Jl+ar2AN6188+Vjyl5MMUMqOtUMCe2scusce8J0HM/Rh
 mCFCq73Dw6oY1D9pEvjSOy9c2M3TlFQ=
X-Proofpoint-ORIG-GUID: IATedx77GiospEqjfiNxnVkAdmJpwXfg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19/11/26 19:39, Peter Maydell wrote:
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
>   net/socket.c      | 4 +++-
>   net/stream_data.c | 1 +
>   2 files changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/net/socket.c b/net/socket.c
> index 1ad03fc9d45..eb0fc4e404b 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
>   
>       size = recv(s->fd, buf1, sizeof(buf1), 0);
>       if (size < 0) {
> -        if (errno != EWOULDBLOCK)
> +        if (errno != EWOULDBLOCK) {
>               goto eoc;
> +        }
> +        return;
>       } else if (size == 0) {
>           /* end of connection */
>       eoc:
> diff --git a/net/stream_data.c b/net/stream_data.c
> index 73b45da9fe3..5dd766cb8cb 100644
> --- a/net/stream_data.c
> +++ b/net/stream_data.c
> @@ -101,6 +101,7 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCondition condition,

Expanding context:

 >       size = qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
 >       if (size < 0) {
>           if (errno != EWOULDBLOCK) {

qio_channel_read() docstring:

  * Returns: the number of bytes read, or -1 on error,
  * or QIO_CHANNEL_ERR_BLOCK if no data is available
  * and the channel is non-blocking

Shouldn't we check the QIOChannel result rather than errno?

         if (size == QIO_CHANNEL_ERR_BLOCK) {
             return G_SOURCE_CONTINUE;
         }
         if (size < 0) {
             goto eoc;
         } else if (size == 0) {
             /* end of connection */
         eoc:

>               goto eoc;
>           }
> +        return G_SOURCE_CONTINUE;
>       } else if (size == 0) {
>           /* end of connection */
>       eoc:


