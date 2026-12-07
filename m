Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB646606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=QpjAKfZ4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xackU-0006SX-JZ; Mon, 07 Dec 2026 12:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xack5-00063j-IU
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:43:15 -0500
Received: from smtpout8.mo536.mail-out.ovh.net ([51.210.91.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xack0-0002Qd-U6
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:43:11 -0500
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net [79.137.60.226])
 by mo536.mail-out.ovh.net (Postfix) with ESMTPS id 4jjqFK2WZzz88C2;
 Mon,  7 Dec 2026 17:43:01 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net. [127.0.0.1])
 by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Mon,  7 Dec 2026 17:43:01 +0000 (UTC)
Received: from mta2.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.164.179])
 by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jjqFK1Y19z460c; Mon,  7 Dec 2026 17:43:01 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.5])
 (Authenticated sender: clg@kaod.org)
 by mta2.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 7FC9B942238; 
 Mon,  7 Dec 2026 17:43:00 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-112S0063ad746f7-f35a-425d-a4eb-3a138ea4aeda,
 1A752642DE65443E0F43A06E821E1853070CCC1D) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <8bcb6860-653e-484e-926d-6365c5c0d5e0@kaod.org>
Date: Mon, 7 Dec 2026 18:42:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/10] tests/qtest: Check unaligned flash sector erases
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Fabiano Rosas <farosas@suse.de>, Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <20261205163305.1623319-11-bin.meng@processmission.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261205163305.1623319-11-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 17304237147339271213
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFVYNtGrj67jG0VcX6ZtMnVIU+6XU8U1dq2lwIb4UOaJtdNiDyNkMJpUhVXS+FAVMPk00qf3mKU+zzlYY7rvkK/dDlhfE4LuWZ/sYSq5Fbefl5+bmq0JSbAqMIIDOvaSr2cU6Mq78OS83MJ/CkMDjMRY+5r46dJJqrtys0JwDlgqHkhzcT1u71zsNMTarOlXaMCKik+LxWBTfkJ4FVmi4dnLGjQz/t4JxxRI4xXc+s9elB2XSpylliy7D5DKmYqh8RY8+PZ8PJGMdK0uTYyBm+IAl8HzSflGfU/QSWCBww3ieT1ZccCPT3upaZzEzjNu9bSJOqe8oi8zigEAuD4o3xtP165nJzp2SvjJYbmhfOX+tPbA+CurpfW3F+EEtyYMQaZBNEEIS22BP5KSdNBpNS910ceNRk+2VzDYrMwwduEe7YGGBzRO3aEtMKmqNNI2Co5I2cwvGfkzFoHGvfdy4GHjVffFP7zYtBhsw1TAuW4T4dx66N9lFKq2KhCnEXHSL7YPbXQvWb2wyDBonn1psBId03ZTrFcbH4Xs1SyaOXIyS4jrIZsPEkH7qaPE/SARxws/7JGX8E3pkWTjQ1ESPjtCDR3KmsoEDHFUk1MePAdhaESKN4KD2AK0x1jpVCtFtZqxSqztS79Vvp3D2yIRJ8/N7BXHuZ7AGdg40qcEdeBzw
DKIM-Signature: a=rsa-sha256; bh=O+ixbWIZNYdBbLPJkqatd1j4zUP+cLVG9Fp0NT685PQ=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796665381; v=1;
 b=QpjAKfZ4XWm/ATHloy2K/ybFsEejoFog8XF8Erxvz+C3W/BEkPnJ0mS1hollgG0v9oVZWlOv
 IUlL/fZ6OqurDJK76+YEOeHFY6xPssH/BhemJ63U53wuDSwbqHPVDTqH+wXRylMsZxdLodIoJWW
 iADsHrxJ3IjfFB75eCgxKM2uCEJv2ZrtkQak7FiU6VPpFPLg5qvO3+X30BXYevIxeOo4ZBV1aXF
 /CunduLWp6sYwzAZDjnCZnJIS7OO5OSPp8Ama9hzp1bCH/QXYGw0UsbCi4FdWKFsM/VcaILnDSq
 Y1iSQOnieohpAo9eEyrZnrjW8oN2HQ3io9KmwZM8+GvRQ==
Received-SPF: pass client-ip=51.210.91.17; envelope-from=clg@kaod.org;
 helo=smtpout8.mo536.mail-out.ovh.net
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 17:32, Bin Meng wrote:
> A sector erase must select the entire containing sector even when its
> address is not aligned. It must preserve data beyond that sector.
> 
> Use an address one byte into the sector in the Aspeed erase test.
> 
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> 
> ---
> 
>   tests/qtest/aspeed-smc-utils.c | 14 +++++++++++++-
>   1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
> index 13fcb99aea4..18b2ba8389c 100644
> --- a/tests/qtest/aspeed-smc-utils.c
> +++ b/tests/qtest/aspeed-smc-utils.c
> @@ -261,6 +261,7 @@ void aspeed_smc_test_erase_sector(const void *data)
>   {
>       const AspeedSMCTestData *test_data = (const AspeedSMCTestData *)data;
>       uint32_t some_page_addr = test_data->page_addr;
> +    uint32_t next_sector_addr = some_page_addr + 65536;
>       uint32_t page[FLASH_PAGE_SIZE / 4];
>       int i;
>   
> @@ -293,11 +294,19 @@ void aspeed_smc_test_erase_sector(const void *data)
>           g_assert_cmphex(page[i], ==, some_page_addr + i * 4);
>       }
>   
> +    /* Mark the first byte outside the sector to check that it is preserved */
> +    spi_ctrl_start_user(test_data);
> +    flash_writeb(test_data, 0, WREN);
> +    flash_writeb(test_data, 0, PP);
> +    flash_writel(test_data, 0, make_be32(next_sector_addr));
> +    flash_writeb(test_data, 0, 0);
> +    spi_ctrl_stop_user(test_data);
> +
>       spi_ctrl_start_user(test_data);
>       flash_writeb(test_data, 0, WREN);
>       flash_writeb(test_data, 0, EN_4BYTE_ADDR);
>       flash_writeb(test_data, 0, ERASE_SECTOR);
> -    flash_writel(test_data, 0, make_be32(some_page_addr));
> +    flash_writel(test_data, 0, make_be32(some_page_addr + 1));
>       spi_ctrl_stop_user(test_data);
>   
>       /* Check the page is erased */
> @@ -306,6 +315,9 @@ void aspeed_smc_test_erase_sector(const void *data)
>           g_assert_cmphex(page[i], ==, 0xffffffff);
>       }
>   
> +    read_page(test_data, next_sector_addr, page);
> +    g_assert_cmphex(page[0], ==, 0x00ffffff);
> +
>       flash_reset(test_data);
>   }
>   

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.


