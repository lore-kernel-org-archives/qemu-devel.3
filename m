Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8E16151E30
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8BEIlo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyBQnhY3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfhMk-00012s-CG; Mon, 21 Dec 2026 12:40:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfhMh-00012i-W6
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 12:40:04 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfhMf-0006wR-PU
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 12:40:03 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQMTt3775779
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:39:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=; b=g8BEIlo+tJaIZHpK
 sQ53v7syAAPp+MiXyWytSGGyY1VBP9vYj1V9X1nbgH90TsO8vxFrjSp6ecd8No7W
 AooSBKofzIAGGxMdphMuskR8Xt3Dd6RcRJk4iYRWuJ6QbLVKlNqA2NU7AMfMh57r
 N48X28qxeyubF81x5usZHKwl6RnnkMRLn1+v/txCLRTn0eEs/dbvzge5nJEWu5mw
 SiHW7HTmGEdHaH1tiACi5/E8zMmtNtODbCsJmBI19T29wrlAlKCmdMEpnTM/jo1f
 twPQQoyCqhQNdoD23xInM+YQbsgOlX736czKAxM4nR/cI0yswtcvBUG6GuWdR8nu
 9cNihg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0nfv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:39:58 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b6202bd000so9704199c88.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 09:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797874797; x=1798479597; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=;
 b=dyBQnhY3vd/Pe0HAYL+TWTUgJD2jvoTN8ZMDx1izwy35h6hpdY2lVarMjJcwwB4tc1
 X2jDx23JGR2kdodvUT7aHehaopEzeJqazKr/5zR2zx8FjWB/0CkOQLLPmRrVoC7kVFk9
 wr5XNObKOqKSbSKVdXiBeuwjghZp2NkX73sqJDxOtJ8D00c3y/HDsp/pHO6cFiS0SS9I
 lg+aWPv2Kks69YgxMkf7H3lyqaL3uDgyt1gkLdhI+ynadqAF8cjuPtXNMxTt0q99nQpG
 BA7IdPGLIwsHTx6uU9kzgkeTThOyqv9/u7xmOQwNpoqE11p69NpFvICtuDpoArz1UbkG
 KCOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874797; x=1798479597;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=;
 b=pJkZNzyfaGrBojoIeI/5miRAEyt+eLJAL/b4jA+uEY1+Hg+onRyeT2KEoY8BjVJKHk
 Ge+5PO01+8X+Qk5BCGdgmTo5zuHmSGPDvgAjnoeejJ7CHpv7Wrw/WlETVc7uvPQVYi/y
 n98QWNfS6kMJQAU+/QRPjdkThvnARyYYyEorimDVcPD7AHpcszwI1kdrKpUqv6hxuh7J
 jJC19bnv2C9csvktlZ3sKjtJ6ryqCnD0oaK4lvhNJ5ScjHDvHNOj8iz02jeEl+gyNLtT
 RtPQo5dhHcI68jtXi1lqJ5WQfHRYtovHDaeDkrk8t8KsMwqbBmeAr3XSu2hF2b8L9dnp
 wLSw==
X-Gm-Message-State: AB4q+uEWHJY+9URNXPWuYuEIcKC30MVvRsOuZ/5ilpCx1sTRig2Gk5GO
 yH8IOLlZY5CeBiCs3YP8RZe2kx2tOS6padMF6PUQBVi7Um+l3818BykigcAggyAWPCXMEJJCj5S
 poD1xP4kPtIuzIuPzI+4TDix4Dpv02MGmXN5cxNRNJt8dTQqOznzh4Wu2Yw==
X-Gm-Gg: AZFdTZf/cpT/Db7OAAoyB9A1YE2LnAQNLwF9ziCZInY8L3r+7gfvx3qsDdY8gJk8dbs
 hVkhxmje/VcnnKGor+k4s7fUWWzaNfS2Vdh8jf8O4jAQuvvsVoJcJp4VtR08zXAHuP5YQVHmGhY
 gBbOm8YadJbpAgPGXr6ygux733vR5vd8MgzdzdgXUIIHE4ZU2H1H6azx8fHqP4kWD60phmH6uE0
 OUsazVAeKEoZrr86q9pnXU/4iDRc9fIJwOOfqBdS+5+k0gb3brt97OPeESM0IWEVVI1hfCKPSnB
 Z0X08CS8ka5BxJjCcamaL/Wr739qZw6UjhfaXyT3H8+bFkCSOr1AAgwrInvDj728DTu938Y1eFK
 Qj0kGH/dskoMZB7XzLEwq4DfMhobO1UhL3DcDSnZNUyECdfJ/+xker1iYWq/W2F/TdK98Ps5tn+
 zoJMxNEHjo1SM=
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id
 a92af1059eb24-1c14fd130d8mr7595814c88.26.1797874797284; 
 Mon, 21 Dec 2026 09:39:57 -0800 (PST)
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id
 a92af1059eb24-1c14fd130d8mr7595780c88.26.1797874796693; 
 Mon, 21 Dec 2026 09:39:56 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c8a84sm30663933c88.11.2026.12.21.09.39.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:39:56 -0800 (PST)
Date: Mon, 21 Dec 2026 09:39:49 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Kevin Huang <kevinhuan@nvidia.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, junjie.cao@linux.dev,
 anisa.su@samsung.com, linux-cxl@vger.kernel.org, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: Re: [PATCH 1/2] hw/cxl: Handle DWORD writes to the mailbox Command
 Register
Message-ID: <20261221093949.00004247@oss.qualcomm.com>
In-Reply-To: <20261210120940.89231-2-kevinhuan@nvidia.com>
References: <20261210120940.89231-1-kevinhuan@nvidia.com>
 <20261210120940.89231-2-kevinhuan@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXzfrNHFqQQVDo
 cZf0IpGFNkvstZZuFDNS1731HIQfmbrQg80JL71WSOcg2rHWPRJYkclS+JnN+b+w+bm9qwmnUv7
 XJCMPWhvy3Tgo6n+iW06Truxc0mzBmcHOtP66awXGnjiYRLb6N4o2zpjv/cC1zuwneMQGHYoTll
 zT0N+QhKaZZlIkcibTNMN+eHIFl8ClM5vxmrgXk0feViEhL/SSz6Gk6zrtMgbaVEbnLGo6aSj4A
 TxJDhst5mfOzSS6X+PZwezZpa+PbTeCOypRQP8dRtb/ZbjNz7ol0aie/jaZi+DTa7a1SUiCNCVr
 5l0u9IcwdKmTFVrp2eEBi5Vifkmid6TksPD+9WZIL9zZwkLezxRoB2lOG3prJqEEPsaElCk74ZZ
 YYAtwQJUw+Ymlq6xGyz5KKOIrXOIuM4HVNHtOPods7eQoBqeqSu1ytXZ8D4lmnJA4rcqxmnEka4
 iie33sRBLC8SpOHuTJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX05Rj6Ezq0Bk9
 ddJXm07w9L9nDiT2Bu77XLtAmzPd8W/LXCSd73OQyZE3+rseeOoYi6jRvhm8bMK6fdEb0VrVN/r
 kKBevbvx7KgcinjMDgOOx2jQrkwgoGo=
X-Proofpoint-ORIG-GUID: qYjeTdLVNg_mQKMn_aZTZeAlLnmitvl9
X-Proofpoint-GUID: qYjeTdLVNg_mQKMn_aZTZeAlLnmitvl9
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29646e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=Ikd4Dj_1AAAA:8 a=IkvaASizWoTkptNUBl8A:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 20:09:39 +0800
Kevin Huang <kevinhuan@nvidia.com> wrote:

> Per the CXL specification, the 64-bit Command Register accepts aligned
> 32-bit (DWORD) writes while the doorbell is clear. Currently,
> mailbox_mem_writel() ignores writes to both the lower and upper DWORD
> offsets, leaving the previous command staged. Consequently, if a guest
> stages Get Supported Logs and tries to replace it with Identify Memory
> Device via two DWORD writes, ringing the doorbell executes the
> previously staged Get Supported Logs command.
> 
> Update mailbox_reg_write() to handle both Command Register offsets,
> using deposit64() to modify the addressed DWORD while preserving the
> other half of the stored command.
> 
> Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5145
> AI-used-for: code
> Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>

Nice catch.

Why not fix it in maibox_mem_writel()?

The reg_state32 and reg_state64 arrays are in a union.
Ends up much simpler than the solution here as just means adding
a pair of address offsets as accepted places to write.

Jonathan


> ---
>  hw/cxl/cxl-device-utils.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
> index e150d74..88fbfa7 100644
> --- a/hw/cxl/cxl-device-utils.c
> +++ b/hw/cxl/cxl-device-utils.c
> @@ -174,7 +174,16 @@ static void mailbox_reg_write(void *opaque, hwaddr offset, uint64_t value,
>  
>      switch (size) {
>      case 4:
> -        mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
> +        if (offset == A_CXL_DEV_MAILBOX_CMD ||
> +            offset == A_CXL_DEV_MAILBOX_CMD + 4) {
> +            uint64_t *cmd =
> +                &cxl_dstate->mbox_reg_state64[R_CXL_DEV_MAILBOX_CMD];
> +
> +            *cmd = deposit64(*cmd, (offset - A_CXL_DEV_MAILBOX_CMD) * 8,
> +                             32, value);
> +        } else {
> +            mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
> +        }
>          break;
>      case 8:
>          mailbox_mem_writeq(cxl_dstate->mbox_reg_state64, offset, value);


