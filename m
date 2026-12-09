Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297D9606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=atR0eGvX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbD8u-00040E-0E; Wed, 09 Dec 2026 03:35:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xbD8r-0003yQ-UQ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:35:14 -0500
Received: from smtpout5.mo537.mail-out.ovh.net ([51.210.91.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xbD8o-0002n5-4L
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:35:13 -0500
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net [79.137.60.37])
 by mo537.mail-out.ovh.net (Postfix) with ESMTPS id 4jkq025B3Bz489d;
 Wed,  9 Dec 2026 08:34:58 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net. [127.0.0.1])
 by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <alistair@alistair23.me>; Wed,  9 Dec 2026 08:34:58 +0000 (UTC)
Received: from mta11.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.37.169])
 by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jkq023zd7z1xsk; Wed,  9 Dec 2026 08:34:58 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.7])
 (Authenticated sender: clg@kaod.org)
 by mta11.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id
 1576A2404415; Wed,  9 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-105G0062c648067-0f36-4a34-8f78-f95aa5d903b6,
 F94B52937F78B90EDFFA2762F005D174D72B1E37) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <016d79f4-767c-4930-9a3d-9fb0a30f54a1@kaod.org>
Date: Wed, 9 Dec 2026 09:34:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/12] hw/block: m25p80: Limit Byte Program commands to
 one byte
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz
 <hreitz@redhat.com>, Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
References: <20261209005639.2765223-1-bin.meng@processmission.com>
 <20261209005639.2765223-6-bin.meng@processmission.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261209005639.2765223-6-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 1347139240855579787
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFJxw7VVxHYWjj6cecAssGVJyHZ+4PYT6S6kj8v7LwUvPJbXeEGNxySOzZDutgsSiN2wuwnBBb/SNiHK5YPqWnmhOFPCwmm2nkcKJN9GnlVcO+2Nwrg2wILOLxRmbBbMJWzk8oNPT1PESpzNtIWOwnY3VmgUkINMQjxAb/XLWuja31H2qy4vtt4/+Jjzpy5AsMeuwxzuwY419UzxrNL52a3MfHLAabBHMPejFaQsXPYDPib77DnwHNyjUUspyrzN5kuDGcsrEwfRD3tn5TCpBIj0s0LZXbckRUALVlogHzn2cTObfDr47QQhSF7WHpCwe98ykGsN7eXTDh2kDEzMFebQKxmTwax79JAPGtf/DtgGKe+iYSgqaIl3c7zXmFKlcLj72QYbRa/sm1YvOLPssP1/DODH79IKvwK1VoPpK52TMyokXEuRkZVA/Rq1Ul4CQn+HdaWOnsA1hzixfYOGoqC4oMS3LluID82rv2tYJ6YMWqaMia6KWxlM4tilM94Jdbd5eOy1erSP3fbcz7zq8bSmZc4gia7+AVPGBI1aL1d4yVwX8IJ2p7OgGMlLqo7p1WeVKoBJgOYZlRU5CCjbPdbtBguv5lt1d8vf2LluxcBhbsiYoi2tYV4nCrSPdDI4dfFSssyylz/7rwnTXcdHke8j6pXAphpo7MiYNQLCDE3qQ
DKIM-Signature: a=rsa-sha256; bh=KjfR0Abo/pPo4J6Djz08PdN0Hlnhxj8Zj1l+D5N0FXI=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796805298; v=1;
 b=atR0eGvXaS707MYncXnsB1uCpH2rbMU0SCbL1B1piJDJyVFUvDjdqr/mWcbCyf/vlNg4m2Ev
 SrCcyTXEe+/taI0wWK0gApGzBgE0wLWT5mkpem0qmsMljbRy31BLYV6x7EuYMfJbwdDISj97zRi
 87G6yfFUw7PcyMIoTaYjRdtSfBzpFHteO1NSqgkaFXfY4DnBShRocoWS3gSDZzGhfI7whjiioty
 i3Kr8HajkRFHoc1DxaXnteFFeD49PCFqedn6ZgsIR7DCqme3Zn4FpScGSCHVQWdi8Asdl28XquM
 JvR4HOv9m+lkhPGfrSGGvDCdr9UktFAft/k4R/syPbYBA==
Received-SPF: pass client-ip=51.210.91.24; envelope-from=clg@kaod.org;
 helo=smtpout5.mo537.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/9/26 01:56, Bin Meng wrote:
> AT26F004 and the supported SST25 devices program one byte with opcode
> 0x02. Treating them as 256-byte page devices writes additional payload
> into neighbouring bytes.
> 
> Set their program unit to one byte and ignore remaining payload until
> chip select is released. This follows AT26F004's specified behaviour.
> 
> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> Tested-by: Cédric Le Goater <clg@kaod.org>
> 
> ---
> 
> Changes in v2:
> - Clear WEL after byte programming enters STATE_IGNORING_DATA
> 
>   hw/block/m25p80.c | 43 +++++++++++++++++++++++++++++++------------
>   1 file changed, 31 insertions(+), 12 deletions(-)
> 
> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> index f534c13da9c..ba8923ffbb0 100644
> --- a/hw/block/m25p80.c
> +++ b/hw/block/m25p80.c
> @@ -183,7 +183,8 @@ static const FlashPartInfo known_devices[] = {
>       { INFO("at25df321a",  0x1f4701,      0,  64 << 10,  64, ER_4K) },
>       { INFO("at25df641",   0x1f4800,      0,  64 << 10, 128, ER_4K) },
>   
> -    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K) },
> +    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K),
> +      .page_size = 1 },
>       { INFO("at26df081a",  0x1f4501,      0,  64 << 10,  16, ER_4K) },
>       { INFO("at26df161a",  0x1f4601,      0,  64 << 10,  32, ER_4K) },
>       { INFO("at26df321",   0x1f4700,      0,  64 << 10,  64, ER_4K) },
> @@ -315,15 +316,24 @@ static const FlashPartInfo known_devices[] = {
>       { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
>   
>       /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
> -    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K) },
> -    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K) },
> -    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K) },
> -    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K) },
> -    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K) },
> -    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K) },
> -    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K) },
> -    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K) },
> -    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K) },
> +    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K),
> +      .page_size = 1 },
> +    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K),
> +      .page_size = 1 },
>   
>       /* ST Microelectronics -- newer production may have feature updates */
>       { INFO("m25p05",      0x202010,      0,  32 << 10,   2, 0) },
> @@ -466,6 +476,7 @@ typedef enum {
>       STATE_COLLECTING_VAR_LEN_DATA,
>       STATE_READING_DATA,
>       STATE_READING_SFDP,
> +    STATE_IGNORING_DATA,
>   } CMDState;
>   
>   typedef enum {
> @@ -1610,7 +1621,8 @@ static int m25p80_cs(SSIPeripheral *ss, bool select)
>               complete_collecting_data(s);
>           }
>           /* Deassert WEL at the end of a non-AAI page program */
> -        if (s->state == STATE_PAGE_PROGRAM && !s->aai_enable) {
> +        if ((s->state == STATE_PAGE_PROGRAM ||
> +             s->state == STATE_IGNORING_DATA) && !s->aai_enable) {
>               s->write_enable = false;
>           }
>           s->len = 0;
> @@ -1638,7 +1650,11 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
>       case STATE_PAGE_PROGRAM:
>           trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
>           flash_write8(s, s->cur_addr, (uint8_t)tx);
> -        s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
> +        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
> +            s->state = STATE_IGNORING_DATA;
> +        } else {
> +            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
> +        }
>   
>           if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
>               /*
> @@ -1708,6 +1724,9 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
>           s->cur_addr = (s->cur_addr + 1) & (M25P80_SFDP_MAX_SIZE - 1);
>           break;
>   
> +    case STATE_IGNORING_DATA:
> +        break;
> +
>       default:
>       case STATE_IDLE:
>           decode_new_cmd(s, (uint8_t)tx);

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.


