Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72530606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=AlYINYIr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVC0-0000vy-9u; Mon, 07 Dec 2026 04:39:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xaVBy-0000vJ-5j
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 04:39:30 -0500
Received: from smtpout10.mo538.mail-out.ovh.net ([51.210.91.39])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xaVBv-0005hZ-5F
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 04:39:29 -0500
Received: from director1.derp.mail-out.ovh.net
 (director1.derp.mail-out.ovh.net [79.137.60.221])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jjcWH3R1qz5wmH;
 Mon,  7 Dec 2026 09:39:23 +0000 (UTC)
Received: from director1.derp.mail-out.ovh.net
 (director1.derp.mail-out.ovh.net. [127.0.0.1])
 by director1.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <alistair@alistair23.me>; Mon,  7 Dec 2026 09:39:23 +0000 (UTC)
Received: from mta6.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.188.39])
 by director1.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jjcWH1XHMz5vLs; Mon,  7 Dec 2026 09:39:23 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.1])
 (Authenticated sender: clg@kaod.org)
 by mta6.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 0CA3A1B4440D;
 Mon,  7 Dec 2026 09:39:21 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-113S00756587123-1b43-4bed-8869-8873fa14ae16,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <4adefc41-ae64-4c48-a899-d6d410b435ce@kaod.org>
Date: Mon, 7 Dec 2026 10:39:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] test/qtest/aspeed_smc-test: Send write enable
 before each page program command
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org,
 qemu-stable@nongnu.org, Alistair Francis <alistair.francis@wdc.com>
References: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
 <20261128-m25p80_write_enable_fix-v3-1-3868feabf9a8@oss.tenstorrent.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261128-m25p80_write_enable_fix-v3-1-3868feabf9a8@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 9136396272133123081
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEUDTuuqfgBNwf6KypYAbbyh0X1U5YhK9A+LhvbbIhvOGMwjRAAFaLxKv3bqLzBklFl2ZL8LQuWBHHL9sOcfWcfGPtxL6smx+Zy77iQZIxfFbrdLSMYV8u2Z2XyG6BoDgy4nCLYjvB9c+FkwagTYEeOGGvSz/E7m0K5gp3ynjBTX784sG1qz+RxrroehtdoFrozKYJbZwz1z7dTTG/BI6lhdzkwhvgVvKAOl2oSA9xaXn8KqmYmuD6iQx6sK96Gs+1f1n7VmsH7q5UQc6V/ZjuGhWZtDLT1dRMzhv0lXnLlm7vH5Oic8Vt9NnUM3mkkwvG19o8nOLDm/3+uDZYeon5YH/7I1yFnNkr+i6iWNo/j6FSKbNzNMIhWbq5rEn1XR230pTcc/uVOZhGxQ2fkUXkYdWPHXvOwDZIMVzgJofX7fxJPmPWMO7p4cH4qNTQZu6tUFRSNZ5jHf2OqJ0AdYgLYBX84zkg9Kx3fXprc6vJwp8m1yxrO3rTSSjRk06LN/k6F2dpbgaW8l1h64RYeCkst2BuEN/eUifdGwIWCIvmJpjmJv44Sk3sMXsWXN9w22TLo08NR3QGrzMgXsLsvSVWPIrMxJxAYs/QgTRxn0cNdvjQUSk57lXFCpK9fl/ob+ctfziAHn0h157EmTZHXk58NhkRS8vo/pvHpCjNpjRzR6Q
DKIM-Signature: a=rsa-sha256; bh=SuJ8tkcwjSkusG7n1Dh/3rAVKceMQsu/1Kivdqc3a74=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796636364; v=1;
 b=AlYINYIrYFgj5g2P69wyK7VWybwhuNJ6Na+GCapw4QFm+0vYj2bvLxjpSOB/K/Pby71jUqUh
 bX3DS1CO40KvYR2BrHNhfk1rL9fKA8ji6WnoVMDsuILD1QqEvy+Wq6MFS2sPYkDDk718z11DxVw
 SeoUSsCea0/LEKKGBrh3XaLSiXD2VJPLOQzWyI2AjOWHJTZ/eT+YOEO2kQByAwydRaNL4PbZdcJ
 tzsL9lY7QhCT8RBWm6X4xn8XVAh/OXULWTNOriWQYFc7sWdrCVhT3IOha5bbPuvt4XUQEqq0dGn
 dcC8LRY50Hy9j5OTjM1axz+1P0SsdIG9TFzdcyvRHXhyA==
Received-SPF: pass client-ip=51.210.91.39; envelope-from=clg@kaod.org;
 helo=smtpout10.mo538.mail-out.ovh.net
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 17:37, Anirudh Srinivasan wrote:
> The M25P80 specification [1] dictates that a write enable (WREN) must
> be sent before a page program (PP), and that the write enable latch
> (WEL) is reset at some point before the PP command has finished.
> 
> The current tests that make use of page program send WREN only once at
> the beginning, before issuing multiple PP commands. The m25p80
> implementation in QEMU doesn't deassert WEL at the end of each PP
> operation (so this isn't an issue currently), but real hardware would
> unset WEL at the end of the first PP command the second PP command would
> fail. Update the tests to send WREN before each PP command.
> 
> The current m25p80 model does not reset the WEL at the end of each PP
> command. This is a bug, and a subsequent commit will fix this.
> 
> [1] https://www.alldatasheet.com/datasheet-pdf/download/22807/STMICROELECTRONICS/M25P80.html
> 
> Fixes: 3e62a32ddb89 ("test/qtest: Introduce a new aspeed-smc-utils.c to place common testcases")
> Cc: qemu-stable@nongnu.org
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>   tests/qtest/aspeed-smc-utils.c | 24 ++++++++++++++++++------
>   1 file changed, 18 insertions(+), 6 deletions(-)
> 
> diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
> index 146332240d..d83fe92153 100644
> --- a/tests/qtest/aspeed-smc-utils.c
> +++ b/tests/qtest/aspeed-smc-utils.c
> @@ -221,9 +221,17 @@ typedef void (*read_page_mem_fn)(const AspeedSMCTestData *data,
>   static void write_page_mem(const AspeedSMCTestData *data, uint32_t addr,
>                              uint32_t write_value)
>   {
> -    spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
> -
> +    /*
> +     * Direct mode (AHB) writes deassert CS after each PP,
> +     * which clears WEL. Re-send WREN before each PP
> +     */
>       for (int i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
> +        spi_ctrl_start_user(data);
> +        flash_writeb(data, 0, WREN);
> +        spi_ctrl_stop_user(data);
> +
> +        spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
> +
>           flash_writel(data, addr + i * 4, write_value);
>       }
>   }
> @@ -465,13 +473,17 @@ void aspeed_smc_test_write_page_mem(const void *data)
>       spi_conf(test_data, 1 << (CONF_ENABLE_W0 + test_data->cs));
>       spi_ctrl_start_user(test_data);
>       flash_writeb(test_data, 0, EN_4BYTE_ADDR);
> -    flash_writeb(test_data, 0, WREN);
>       spi_ctrl_stop_user(test_data);
>   
> -    /* move out USER mode to use direct writes to the AHB bus */
> -    spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
> -
>       for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
> +        /* Send WREN before each PP as WEL is cleared */
> +        spi_ctrl_start_user(test_data);
> +        flash_writeb(test_data, 0, WREN);
> +        spi_ctrl_stop_user(test_data);
> +
> +        /* Switch to direct mode to execute PP */
> +        spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
> +
>           flash_writel(test_data, my_page_addr + i * 4,
>                  make_be32(my_page_addr + i * 4));
>       }
> 

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.


