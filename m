Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045ED606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=KFl2B9nh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPcC-0003Ty-I2; Fri, 04 Dec 2026 04:30:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xZPcB-0003TZ-As
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:30:03 -0500
Received: from smtpout8.mo536.mail-out.ovh.net ([51.210.91.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xZPc7-0004pn-Uc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:30:03 -0500
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net [79.137.60.225])
 by mo536.mail-out.ovh.net (Postfix) with ESMTPS id 4jgmRc6W0Mz88J0;
 Fri,  4 Dec 2026 09:29:48 +0000 (UTC)
Received: from director5.derp.mail-out.ovh.net
 (director5.derp.mail-out.ovh.net. [127.0.0.1])
 by director5.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Fri,  4 Dec 2026 09:29:48 +0000 (UTC)
Received: from mta2.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.96.99])
 by director5.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jgmRc3dRLz6Lxx;
 Fri,  4 Dec 2026 09:29:48 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.1])
 (Authenticated sender: clg@kaod.org)
 by mta2.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 1E2EE9417E3; 
 Fri,  4 Dec 2026 09:29:48 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-103G0052b83c983-4cd2-42c2-b086-49bcc0310fad,
 B28C945B33D13C9AABB67E0E1C477D3EE4429F37) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <9792d311-0aec-40d5-ac1a-7646262afc46@kaod.org>
Date: Fri, 4 Dec 2026 10:29:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/3] hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
To: Jamin Lin <jamin_lin@aspeedtech.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Kane Chen <kane_chen@aspeedtech.com>,
 "open list:ASPEED BMCs" <qemu-arm@nongnu.org>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
Cc: Troy Lee <troy_lee@aspeedtech.com>
References: <20261125031225.3810653-1-jamin_lin@aspeedtech.com>
 <20261125031225.3810653-2-jamin_lin@aspeedtech.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261125031225.3810653-2-jamin_lin@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 9803210491489659915
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFKvwF9ZOKAQ389opFUelF//0wmnGKtAVp0mZjLJjyz41zdCuqTd+0E7IbLxZaHqwlrlnZGDF06vxDXAR+KxwB58XH65/iRYySLVZhFIahtLu3ZftmfhXlOgeAwLy+JUKac2y679KCZ+i5rckEtVgb7RxDYedBX92JB5WeCMemd1V7/a6Ix3tBFOM1KOHoS246vq26ZHYMjBzzhK+cyJ4O3Ra9ENVy99fxdWjFm93qLblNYZiQajWqAdTycgweoStMfYblZDBidz7Vrbih8YXkUC1CLqX/1YrkaeqDnwVfbD1nOgK07/42098OimwpMSQTujgs8SqJQcdmJ8SslQ6/ZSTGcnYWSf1dxFiIRpSAURps05ql69M/R31jY/8baUXvCc92e2YUnswwH05BHNYbOvT8caCvam2R/KLPIH2DTa4/clt0E/aA+uSb+kcPi6yPkPcGnBIj2/NyW8TBozo8zZnnEIAAPgp6bUjwDfEmC9lSkLFJ1kZWWoEoiqPL/CEXSbiZ5GU+wfXusI7DmapcxUeQ5eukfgKaOqMRWODOqV1yoYbNl0Z5QnfLaRPp45foOMp2HcJ5BnOO6+ygHlBpLATaqkq9TyCdQDR5+n4fex6lWrW6qApHgkMbMyhZwkcDqKwhv0vpTIjcTyIYi/r/OFrko6SGlrFOMiPpFsV+jIw
DKIM-Signature: a=rsa-sha256; bh=PYWrK0UmVjbpgRydPXHL8YNx3WBSZMWRqMb5IU8VQ44=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796376589; v=1;
 b=KFl2B9nh91ohEQO+eXQ5ZwP6cGriqNCBb7G9nEwKMXB3cYCYPHnpetXwhCatn4uHqWT0a9kv
 VkmyMjNm+aUbUYt+TOzq9VWW2qDcwv/Ziolt2MLWEoF+2tTSyiaXh91cuVDVu78Iij7ngwN4Uhc
 w+VIsAJthrTMaz54xvQJSTr1iOylslw3qA4uqn60RALrXFqwbRWotQJTJ6bpI6zFPaZaD9pHq9w
 lhMMU3C3IijndPNYg/J06hp8JFGaYoW73SSkalLCBx0TgXTMm8MQb54rTUZrcqAapKXJ2zHq5Y1
 IM46S9VQSTzPq+3tfjUdLfBWVVtoBUdRH2yvkgbKVoI8g==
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 11/25/26 04:12, Jamin Lin wrote:
> The RC has one interrupt line for both INTx and MSI. It should be high
> when (INT_STS & INT_EN) != 0 or an MSI is pending.
> 
> The model only updates the line when a device raises or lowers its
> INTx. A write to INT_EN does not update it. The guest firmware masks an
> INTx while the handler runs, so an INTx that comes in during the
> handler is lost.
> 
> For example, with INTD (bit 3, 0x8):
> 
>    1. The device raises INTD.
>    2. The guest firmware masks INTD.
>    3. The device lowers INTD.
>    4. The device raises INTD again.
>    5. The guest firmware unmasks INTD.
> 
>    step  INT_EN  INT_STS  line
>    1     0x8     0x8      1
>    2     0x0     0x8      1
>    3     0x0     0x0      0
>    4     0x0     0x8      0
>    5     0x8     0x8      0    (should be 1)
> 
> The guest never sees the interrupt from step 4.
> 
> INTx and MSI also overwrite each other on the line. If an MSI is
> pending (MSI_STS0 = 0x1) and a device lowers INTD, the line drops to 0.
> If INTD is pending (INT_STS = 0x8) and the guest clears the last MSI,
> the line drops to 0 as well.
> 
> Compute the line in one place, aspeed_pcie_rc_update_irq(), and call
> it on INTx changes, MSI changes and INT_EN writes.
> 
> Fixes: f002aa35f320 ("hw/pci-host/aspeed: Add AST2600 PCIe config space and host bridge")
> Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
> ---
>   hw/pci-host/aspeed_pcie.c | 41 +++++++++++++++++++++++++++++----------
>   hw/pci-host/trace-events  |  6 +++---
>   2 files changed, 34 insertions(+), 13 deletions(-)
> 
> diff --git a/hw/pci-host/aspeed_pcie.c b/hw/pci-host/aspeed_pcie.c
> index ceb010f213..2362409ab7 100644
> --- a/hw/pci-host/aspeed_pcie.c
> +++ b/hw/pci-host/aspeed_pcie.c
> @@ -89,12 +89,29 @@ static void aspeed_pcie_root_port_class_init(ObjectClass *klass,
>   
>   #define ASPEED_PCIE_CFG_RC_MAX_MSI 64
>   
> +/*
> + * INTx and MSI share one RC interrupt line. Compute it from both, so one
> + * does not lower the line while the other is still pending.
> + */
> +static void aspeed_pcie_rc_update_irq(AspeedPCIECfgState *cfg)
> +{
> +    uint32_t msi_sts0 = cfg->regs[cfg->rc_regs->msi_sts0_reg];
> +    uint32_t msi_sts1 = cfg->regs[cfg->rc_regs->msi_sts1_reg];
> +    uint32_t int_sts = cfg->regs[cfg->rc_regs->int_sts_reg];
> +    uint32_t int_en = cfg->regs[cfg->rc_regs->int_en_reg];

shouldn't we mask with H2X_RC_INT_INTX_MASK ? Same for the MSIs.

> +    bool level;
> +
> +    level = (int_sts & int_en) || msi_sts0 || msi_sts1;

Why don't we check msi_en[01] too ?

Thanks,

C.

> +    trace_aspeed_pcie_rc_update_irq(cfg->id, int_sts, int_en, msi_sts0,
> +                                    msi_sts1, level);
> +    qemu_set_irq(cfg->rc.irq, level);
> +}
> +
>   static void aspeed_pcie_rc_set_irq(void *opaque, int irq, int level)
>   {
>       AspeedPCIERcState *rc = (AspeedPCIERcState *) opaque;
>       AspeedPCIECfgState *cfg =
>           container_of(rc, AspeedPCIECfgState, rc);
> -    bool intx;
>   
>       assert(irq < PCI_NUM_PINS);
>   
> @@ -104,10 +121,8 @@ static void aspeed_pcie_rc_set_irq(void *opaque, int irq, int level)
>           cfg->regs[cfg->rc_regs->int_sts_reg] &= ~BIT(irq);
>       }
>   
> -    intx = !!(cfg->regs[cfg->rc_regs->int_sts_reg] &
> -              cfg->regs[cfg->rc_regs->int_en_reg]);
> -    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, intx);
> -    qemu_set_irq(rc->irq, intx);
> +    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, level);
> +    aspeed_pcie_rc_update_irq(cfg);
>   }
>   
>   static int aspeed_pcie_rc_map_irq(PCIDevice *pci_dev, int irq_num)
> @@ -129,7 +144,7 @@ static void aspeed_pcie_rc_msi_notify(AspeedPCIERcState *rc, uint64_t data)
>       cfg->regs[reg] |= BIT(data % 32);
>   
>       trace_aspeed_pcie_rc_msi_set_irq(cfg->id, data, 1);
> -    qemu_set_irq(rc->irq, 1);
> +    aspeed_pcie_rc_update_irq(cfg);
>   }
>   
>   static void aspeed_pcie_rc_msi_write(void *opaque, hwaddr addr, uint64_t data,
> @@ -541,6 +556,10 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr addr, uint64_t data,
>               s->regs[R_H2X_TX_STS] |= R_H2X_TX_STS_IDLE_MASK;
>           }
>           break;
> +    case R_H2X_RC_H_INT_EN:
> +        s->regs[reg] = data;
> +        aspeed_pcie_rc_update_irq(s);
> +        break;
>       /* preserve INTx status */
>       case R_H2X_RC_H_INT_STS:
>           if (data & H2X_RC_INT_INTDONE_MASK) {
> @@ -567,8 +586,7 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr addr, uint64_t data,
>   
>           if (!s->regs[R_H2X_RC_H_MSI_STS0] &&
>               !s->regs[R_H2X_RC_H_MSI_STS1]) {
> -            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);
> -            qemu_set_irq(s->rc.irq, 0);
> +            aspeed_pcie_rc_update_irq(s);
>           }
>           break;
>       default:
> @@ -718,6 +736,10 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hwaddr addr,
>           }
>           break;
>   
> +    case R_H2X_INT_EN:
> +        s->regs[reg] = data;
> +        aspeed_pcie_rc_update_irq(s);
> +        break;
>       case R_H2X_INT_STS:
>           s->regs[reg] &= ~data | R_H2X_INT_STS_INTX_MASK;
>           break;
> @@ -740,8 +762,7 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hwaddr addr,
>   
>           if (!s->regs[R_H2X_MSI_STS0] &&
>               !s->regs[R_H2X_MSI_STS1]) {
> -            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);
> -            qemu_set_irq(s->rc.irq, 0);
> +            aspeed_pcie_rc_update_irq(s);
>           }
>           break;
>       default:
> diff --git a/hw/pci-host/trace-events b/hw/pci-host/trace-events
> index a6fd88c2c4..26730beafc 100644
> --- a/hw/pci-host/trace-events
> +++ b/hw/pci-host/trace-events
> @@ -1,10 +1,10 @@
>   # See docs/devel/tracing.rst for syntax documentation.
>   
>   # aspeed_pcie.c
> -aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: num %d set IRQ leve %d"
> +aspeed_pcie_rc_update_irq(uint32_t id, uint32_t int_sts, uint32_t int_en, uint32_t msi_sts0, uint32_t msi_sts1, int level) "%d: INT_STS 0x%x INT_EN 0x%x MSI_STS0 0x%x MSI_STS1 0x%x level %d"
> +aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: INTx %d level %d"
>   aspeed_pcie_rc_msi_notify(uint32_t id, uint64_t addr, uint64_t data) "%d: 0x%" PRIx64 " data 0x%" PRIx64
> -aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t unm, int level) "%d: num 0x%" PRIx64 " set IRQ level %d"
> -aspeed_pcie_rc_msi_clear_irq(uint32_t id, int level) "%d: clear IRQ level %d"
> +aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t num, int level) "%d: num 0x%" PRIx64 " set IRQ level %d"
>   aspeed_pcie_cfg_read(uint32_t id, uint64_t addr, uint32_t value) "%d: addr 0x%" PRIx64 " value 0x%" PRIx32
>   aspeed_pcie_cfg_write(uint32_t id, uint64_t addr, uint32_t value) "%d: addr 0x%" PRIx64 " value 0x%" PRIx32
>   aspeed_pcie_cfg_rw(uint32_t id, const char *dir, uint8_t bus, uint8_t devfn, uint64_t addr, uint64_t data) "%d: %s bus:0x%x devfn:0x%x addr 0x%" PRIx64 " data 0x%" PRIx64


