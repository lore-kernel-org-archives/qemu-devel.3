Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB90606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:40:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffUa-0005oq-4z; Mon, 21 Dec 2026 10:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xffUX-0005mn-B1
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:40:01 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>) id 1xffUU-0003US-LF
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:40:01 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwB3f9tDSClrq6hGAA--.47974S2; 
 Mon, 21 Dec 2026 23:39:47 +0800 (CST)
Received: from [192.168.31.147] (unknown [113.246.117.152])
 by mail (Coremail) with SMTP id AQAAf8DwbHM6SClr3yYMAQ--.1916S2;
 Mon, 21 Dec 2026 23:39:42 +0800 (CST)
Message-ID: <249bd1a8-902e-449a-bf99-e7d90a82a328@phytium.com.cn>
Date: Mon, 21 Dec 2026 23:39:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] hw/pci/pcie_doe: Reject DOE_GO operations if already
 underway
To: alistair23@gmail.com, qemu-devel@nongnu.org, mst@redhat.com,
 alistair.francis@wdc.com
References: <20261217032014.1498380-1-alistair.francis@wdc.com>
 <20261217032014.1498380-2-alistair.francis@wdc.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <20261217032014.1498380-2-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: AQAAf8DwbHM6SClr3yYMAQ--.1916S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAQBWsoLMoG4wAps9
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvdXoW7Gw15WFWxGF4xXFy8ur1Dtrb_yoWkGFX_ur
 yIkF92vrWUtr45uw1UCF4Fqr1Ska98WFsFka1xGr45Ga17G345CF1DXryrXa13WwnrXrZa
 vw1fXay5C3W5ujkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrnU
 Uv73VFW2AGmfu7jjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUU
 UUUU=
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: 11
X-Spam_score: 1.1
X-Spam_bar: +
X-Spam_report: (1.1 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_SBL_CSS=3.335,
 RCVD_IN_XBL=0.375, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alistair,

On 2026/12/17 11:20, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
>
> If a previous respose is still ready we should reject new DOE_GO
> operations.
nit: s/respose/response/

For the whole series:

Reviewed-by: Tao Tang <tangtao1634@phytium.com.cn>

Thanks.
>
> It is both wrong but also allows the guest to perform a buffer overflow
> by starting multiple operations and overflowing the memcpy() in
> pcie_doe_set_rsp().
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3506
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>   hw/pci/pcie_doe.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/pci/pcie_doe.c b/hw/pci/pcie_doe.c
> index 1bc2b4578163..a918b1ecbf45 100644
> --- a/hw/pci/pcie_doe.c
> +++ b/hw/pci/pcie_doe.c
> @@ -214,7 +214,7 @@ static void pcie_doe_prepare_rsp(DOECap *doe_cap)
>       int p;
>       bool (*handle_request)(DOECap *) = NULL;
>   
> -    if (doe_cap->status.error) {
> +    if (doe_cap->status.error || doe_cap->status.ready) {
>           return;
>       }
>   


