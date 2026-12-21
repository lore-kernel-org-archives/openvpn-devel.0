Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CDC606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lA+csbQ7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AtKaQ0cS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CetLKZoC;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=nvGUweR0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=oXUEjBcit0r37o25bJFiK4rhnvcuwoyoL7bb738qK+k=; b=lA+csbQ7W7Bx7ar+6wCZhTGbu0
	Az0W9je3H93QQlxl2sar75KGUHlpQ8Cg7xoF5labcP3PfSMs7wqBLMEsDvXGRG35fxqF1Uh/wNQxL
	epXu75wDUAHE/y2xBWRm8DqsHhgpjzmo86JYia2lWc6YjV/nSoBhNcBYpg6I1gnmGBxE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcEB-000000003WV-3KQt;
	Mon, 21 Dec 2026 12:10:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xfcE9-000000003WN-3X2s
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:10:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kBIbSGSRx3NB8n1CH0y+cHwLvNBpzIrRioMQBPr8NbA=; b=AtKaQ0cSHKGorbGBUCW8xpsIKL
 ZDFWBifo1cmk91OcIIqSuyUd7d3tzi0DAeVWJaLcpqizlWXwn47TjhVObEalzfzGdOE7vE1UCw7Yg
 FG6tEdJcesn8aHwj9md2qxBJBJJxF/kriSiS/3Pl+iQDYfFnp8eT8pyec8+8mVlbzAsI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kBIbSGSRx3NB8n1CH0y+cHwLvNBpzIrRioMQBPr8NbA=; b=CetLKZoCC6xXu6cjMGD3aHfd3j
 sBcSlH81gyrfXKbDkJRVAUp22+UczWmq4j9EW0Q5j61Yhl3nDbdYjeSa3TcpIxlGssB6mFARI4lqZ
 3r9xFJtfJyB/sVBiNf3gX5+Q5P9YVKQSUVeQ/1TChG86nEGQXgwrom6tdATsBO7ibbkc=;
Received: from mout-p-201.mailbox.org ([80.241.56.171])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfcE8-000000000G5-2cp9 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:10:53 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtHCS4H2tzMlqK;
 Mon, 21 Dec 2026 13:10:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797855044;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kBIbSGSRx3NB8n1CH0y+cHwLvNBpzIrRioMQBPr8NbA=;
 b=nvGUweR09Pdz5y5Wg4YOYMaBmVTApwwkAiakyXZWuYF/4DDruw+hJrIXJUawi57b5d49A+
 oEKZ2/jxO7iKk+UU6irWed9YBj0Kif7Dq1a6zBYxTXPyxN+mMN+2TRs960HZoMuOdBr/7/
 BeUNUiOSByfoBkBxN7BvBQM5hHcclHzR9Q7TNWsafaCcSEwI/PSw/DFWGRmn/ZVOIIaDos
 ZTXLi+CEjIeikC8yk+d5F5NL7CZkrMxA5+jebiG4BZ7Fw9V6iLsQ1PfDTafzP1DPGDtdHu
 cWzdSncyXDuqcknObSS3mKBquU0y7sYfmv4w32xFyaD9DdAVjswiCNHK//rz6Q==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Mon, 21 Dec 2026 13:10:42 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Lukasz <lukasz.przybylik@jrdltd.co.uk>
Message-ID: <aykXQkFGEj88Q4uK@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <20261217121028.2008387-1-lukasz.przybylik@jrdltd.co.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217121028.2008387-1-lukasz.przybylik@jrdltd.co.uk>
X-Rspamd-Queue-Id: 4jtHCS4H2tzMlqK
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfcE8-000000000G5-2cp9
Subject: Re: [Openvpn-devel] [PATCH] Allow reading the PKCS#11 token PIN
 from a file
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: openvpn-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cursory glance at the code.

On Thu, Dec 17, 2026 at 12:10:28PM +0000, Lukasz wrote:
> +    else if (streq(p[0], "pkcs11-pin") && p[1] && !p[2])
> +    {
> +        VERIFY_PERMISSION(OPT_P_GENERAL);
> +        if (p[1])

p[1] can't be false here.

> +        {
> +            options->pkcs11_pin_file = p[1];
> +        }
> +        else
> +        {
> +            options->pkcs11_pin_file = NULL;

And this is the default value anyway.

> +        }
> +    }
>  #endif /* ifdef ENABLE_PKCS11 */
>      else if (streq(p[0], "rmtun") && !p[1])
>      {
> diff --git a/src/openvpn/pkcs11.c b/src/openvpn/pkcs11.c
> index 36102241..07a1900f 100644
> --- a/src/openvpn/pkcs11.c
> +++ b/src/openvpn/pkcs11.c
> @@ -39,6 +39,16 @@
>  #include "console.h"
>  #include "pkcs11_backend.h"
>  
> +
> +struct pkcs11_context
> +{
> +    int nPINCachePeriod;
> +    struct user_pass token_pass;
> +    const char *pin_file;
> +};
> +
> +static struct pkcs11_context pkcs11_ctx; /* GLOBAL */
> +
>  static time_t
>  __mytime(void)
>  {
> @@ -172,6 +182,41 @@ _pkcs11_openvpn_log(void *const global_data, unsigned flags, const char *const s
>      msg(_pkcs11_msg_pkcs112openvpn(flags), "%s", Buffer);
>  }
>  
> +
> +static PKCS11H_BOOL
> +pkcs11_password_setup(
> +    const char *pkcs11_pin_file,
> +    struct user_pass *token_pass)
> +{
> +    if (!token_pass)
> +    {
> +        return false;
> +    }
> +    if (pkcs11_pin_file)
> +    {
> +        msg(M_INFO, "pkcs11_password_setup - pkcs11_pin_file='%s'", pkcs11_pin_file);
> +    }
> +    else
> +    {
> +        /* If pin file is not provided, clear the token_pass and continue */
> +        CLEAR(token_pass);
> +        return true;
> +    }
> +    token_pass->defined = false;
> +    token_pass->nocache = true;
> +
> +    if (!strlen(token_pass->password))
> +    {
> +        get_user_pass(
> +            token_pass,
> +            pkcs11_pin_file,
> +            UP_TYPE_PRIVATE_KEY,
> +            GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY);
> +    }
> +
> +    return true;
> +}
> +
>  static PKCS11H_BOOL
>  _pkcs11_openvpn_token_prompt(void *const global_data, void *const user_data,
>                               const pkcs11h_token_id_t token, const unsigned retry)
> @@ -206,11 +251,15 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
>                             const pkcs11h_token_id_t token, const unsigned retry, char *const pin,
>                             const size_t pin_max)
>  {
> -    struct user_pass token_pass;
>      char prompt[1024];
> -    CLEAR(token_pass);
> +    struct pkcs11_context *ctx = NULL;
> +
> +    if (!global_data)
> +    {
> +        return false;
> +    }
> +    ctx = (struct pkcs11_context *)global_data;
>  
> -    (void)global_data;
>      (void)user_data;
>      (void)retry;
>  
> @@ -218,19 +267,23 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
>  
>      snprintf(prompt, sizeof(prompt), "%s token", token->label);
>  
> -    token_pass.defined = false;
> -    token_pass.nocache = true;
> +    ctx->token_pass.defined = false;
> +    ctx->token_pass.nocache = true;
>  
> -    if (!get_user_pass(&token_pass, NULL, prompt,
> -                       GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY
> -                           | GET_USER_PASS_NOFATAL))
> +    if (
> +        !strlen(ctx->token_pass.password)
> +        && !get_user_pass(
> +            &ctx->token_pass,
> +            NULL,
> +            prompt,
> +            GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY | GET_USER_PASS_NOFATAL))

This is very ugly. Maybe at least put the flags in a variable so it gets a bit shorter?

>      {
>          return false;
>      }
>      else
>      {
> -        strlcpy(pin, token_pass.password, pin_max);
> -        purge_user_pass(&token_pass, true);
> +        strlcpy(pin, ctx->token_pass.password, pin_max);
> +        purge_user_pass(&ctx->token_pass, true);
>  
>          if (strlen(pin) == 0)
>          {
> @@ -244,12 +297,26 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
>  }
>  
>  bool
> -pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod)
> +pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod,
> +                  const char *pin_file)
>  {
>      CK_RV rv = CKR_FUNCTION_FAILED;
> +    pkcs11_ctx.nPINCachePeriod = nPINCachePeriod;
>  
>      dmsg(D_PKCS11_DEBUG, "PKCS#11: pkcs11_initialize - entered");
>  
> +    if (!pkcs11_password_setup(pin_file, &pkcs11_ctx.token_pass))
> +    {
> +        msg(M_FATAL, "PKCS#11: Cannot initialize pkcs11 password");
> +        return false;
> +    }
> +
> +    if (!pkcs11_password_setup(pin_file, &pkcs11_ctx.token_pass))
> +    {
> +        msg(M_FATAL, "PKCS#11: Cannot initialize pkcs11 password");
> +        return false;
> +    }

Duplicated code?

>      if ((rv = pkcs11h_engine_setSystem(&s_pkcs11h_sys_engine)) != CKR_OK)
>      {
>          msg(M_FATAL, "PKCS#11: Cannot initialize system engine %ld-'%s'", rv,
> @@ -277,13 +344,13 @@ pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod)
>          goto cleanup;
>      }
>  
> -    if ((rv = pkcs11h_setTokenPromptHook(_pkcs11_openvpn_token_prompt, NULL)) != CKR_OK)
> +    if ((rv = pkcs11h_setTokenPromptHook(_pkcs11_openvpn_token_prompt, &pkcs11_ctx)) != CKR_OK)
>      {
>          msg(M_FATAL, "PKCS#11: Cannot set hooks %ld-'%s'", rv, pkcs11h_getMessage(rv));
>          goto cleanup;
>      }
>  
> -    if ((rv = pkcs11h_setPINPromptHook(_pkcs11_openvpn_pin_prompt, NULL)) != CKR_OK)
> +    if ((rv = pkcs11h_setPINPromptHook(_pkcs11_openvpn_pin_prompt, &pkcs11_ctx)) != CKR_OK)
>      {
>          msg(M_FATAL, "PKCS#11: Cannot set hooks %ld-'%s'", rv, pkcs11h_getMessage(rv));
>          goto cleanup;



-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
