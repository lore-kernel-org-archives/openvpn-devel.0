Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0B7606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=muImTaJ3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WjvDxk5X;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AfZsgCaO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dHsGRQdM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wqw6h1H9C3jx/UPHGKAfPMhvHu2XoY2ZA/FRbKntTmI=; b=muImTaJ3uU8ycovlFqO4dHVsTB
	rOvbMCUhZm+RXYm8HDsUQdL+Fs0doFlAE69ACNrix4Ne0+7Z0fikNmoeTqtVOVQWJIQlfMrlHVs4h
	jjI/aIokWL9yQLKOV2XbzV5ftffhvjx2zlxkuE4yH/yVwmDDIPKCQfGF2+64jabWuFvs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg8QN-000000007i2-48F0;
	Tue, 22 Dec 2026 22:33:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg8QM-000000007hn-3vXf
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:33:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HQzq+3uT3E/JHRVDTUvfKTSVIydgDa3EqyX5u2QumBM=; b=WjvDxk5XPx4igbVYQZcLsi/mf/
 Vef5Vj6kT5eLlMthenz22VcpjH0X9g8YmNpJd/A0Bu1UaWpqamDE+gjH/kbYX9DpkqUoOn/DCSQtT
 1Cofq5fYZL1skOm8Pq4GR5iTy9gHqxAbh+QDP2M95megksOwhtfOZWCR/Q8a+sbO4Ubc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HQzq+3uT3E/JHRVDTUvfKTSVIydgDa3EqyX5u2QumBM=; b=AfZsgCaOl2i+nImzb+ba3MjBnC
 N2hwOwzCn/8yYdz+nUtuAZ6mDQUDKSBlyEJ4ZlCWmaS0pKaYtYx9UMPLQHuD+f+qFvU5csxuEhxHE
 mSCIUE1zi7qGeF6K+B7HXUu7SW8UYJqhW7+3tAm4pPzvgvEackaOYbPvwTwdRtBWTQQY=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg87L-000000008Hy-2NMj for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:14:00 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so819769f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797977633; x=1798582433; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HQzq+3uT3E/JHRVDTUvfKTSVIydgDa3EqyX5u2QumBM=;
 b=dHsGRQdMlAntcc857wuwTKfTis++79TUgPhfa5t/SOJMx2Ik0FvHYT9E8FwmrF9KQm
 LLlcUq2LuGVm8ZnWrsbzdmwU33EKCsdGecj1lIxFq3Vd8cphjDG2oVLpwLqfonM39E62
 QvaiMAwt5Ce2JoGkr2izXgNXDqKNEW91v4RKe8VYTwKr0rsjUXcb8G+TWCXiBhFtQroE
 Pqtyh7N4U6pYfOR9JgdWCHitAS3aArdQGhCGLx1Mga/4pQcz5m6fUo9Uwqwl3RBRp7Qd
 lrkZ0QUNBsx4AAoFvONrXWtrNnjkOpM+nRDfGsZM0y+2srccM2ILTWjAHGB2XWBB+jS3
 Rduw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977633; x=1798582433;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HQzq+3uT3E/JHRVDTUvfKTSVIydgDa3EqyX5u2QumBM=;
 b=n2k94PTCwNf3eH49z7DaC15yY+nZ/+MxZGf+d8dSq+rOSmKQUlOq+irX/shi9z9N9U
 Vjrb2JOUBR5BoS/ms55ONHnq9a8Vm5Epj6ZEJlBTTt0zVAszITG0cLveo4cW6X5PpdnP
 glrcKCPq5sHC03VzROqkTLkGYl4UGT9XOx+Phjw9ONbmlzu5egah2TcZt0IkO0+J9Dqs
 gmZzJaZN7NQj1ZebU/gqlorvdBqY4VrhORojlh8X/az/RoRDo8B9akiBLBBNwBh2uz9m
 KEntmOHWHfii24f1P/NrWhZu4A7cwx1HECRaYuyk6DLTYfGx8WBqWfWjCuSUyhzO1GWP
 hw0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHQp9R79CUPxn290dx+F+ihAl1rbyIhYdp1sUNjIWnGHWQR6iYWsbabLGsMqV7nwkipqM25Kmd5o+TX4PHA@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH4atRzfeFAY93MmhE2G6R4m7q7BdZRJnG9E296mUvVnLZ/VTHq
 hr4WvyhitGHAEfkOGC558ciFXITBlRG4cxBWCME9dKzFKTj8b+/tGUD0laBY8wDfPyzqe5hWSaq
 sw6WzblNqp9b0n/Zg2FJxSswmguB2o9KVDdcQfqIixgzaPZ1UKTRUs73kAaq6NjOo675X
X-Gm-Gg: AZFdTZdliaMJpUGRy3KpLmz1BAKPnrFVxS570deJe8tet0wXuZD3+AThAj9CKWWOPH9
 k285ZRKojuCEZvt6jlL4uyWCyLHFzI5vPnlC3kDsUq6I4a2pxutY9IEAtVS9ZJx++1HMVa/NaxR
 fSbquOIPVFlQDm2qKLvG+x/k0oQPByI91CTPGoGa+5i9AnpFvqak7qJkX8lf7uSPnsVUBRydBgt
 fU7WEV83hfUi7sO2wlrKiVGDKQHZ9qKkMBlHw3u6SYuqUxXXyABr3u8E7mhl3y11vyu+hBbFglR
 pWnwl64ufzK5cpJYN7vWgJWnU+/cVgnYn9tygVCVtPX/jHOk9XAwyfEuURxM5tmzkn+iinWLmf8
 0soaWwdnvH3oBvsc5FlBng74ZFnQ9MMTlFIpAyqZjeZxmEv8Qi0+5H5R4aOgkl6RsAFbygbHNQ2
 9iA7H2oXST40ykt+q0w5VqZrwW5r089jLXD7jqjXsPoyrkK22MjSNTJI9rZ8nn5NG1Sjb5HD2yS
 EMMnY6SWE6VkfKlogD6HVxMqXc6KP0Lj3a4Hs0ksnymGDaw0E96nOANcAyuTXt3XwseA/9wZmm4
 VT3Ls2uV35B/zQT4JyMEVoLuNVF5f+0rSY2bCTgfXVS/FjeUNTdIM3iDIDp16SsHqlOcCDk08tn
 6MrnM6gT374+JivIAJuJXi1gBn6mYy2QuOL221yHwG+1xllI0y4rR4BUQgbjgKzvn/MQvbMZutm
 goJgcAe9Wn4/UCKruXO+9gxlpgpFeeQo3ZOdTC/w==
X-Received: by 2002:adf:e312:0:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4effe7bde30mr5155076f8f.46.1797977632742; 
 Tue, 22 Dec 2026 14:13:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a372csm144300f8f.16.2026.12.22.14.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:13:52 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 22:13:51 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 31bfac9948e62df7a841867ac114d54e66fc6d82
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 22:13:51 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fdb40d3a07b77401ac55d01acb05a05e99328fc8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg87L-000000008Hy-2NMj
Subject: [Openvpn-devel] [S] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6893359602840117554=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6893359602840117554==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Xbe0ViAzDsI="; charset=UTF-8

--Xbe0ViAzDsI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan=
 Cojocaru=2E

Gert Doering has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change=
 subject: env_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review=
-1

(1 comment)

File src/openvpn/env_set=2Ec:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2449/comment/ed202742_ecefcde6?usp=3Demail :
PS1, Line 382:=
         secure_memzero((char *)val_tmp, strlen(val_tmp));
> Thanks for tha=
t=2E [=E2=80=A6]
So, gerrit 2461 is in=2E  Please rebase, and return to usi=
ng `string_mod_const()` here=2E



-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ger=
rit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Gerrit-Change-Numb=
er: 2449
Gerrit-PatchSet: 2
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
G=
errit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 22=
 Dec 2026 22:13:51 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes
Com=
ment-In-Reply-To: Hansaem Wi <hansaemw@gmail=2Ecom>
Comment-In-Reply-To: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>

--Xbe0ViAzDsI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan Cojocaru=2E </p=
>
<p>Gert Doering has posted comments on this change by Hansaem Wi=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/env_set=2Ec=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2449/comment/ed202742_ecefcde6?usp=3Demail"=
>Patch Set #1, Line 382:</a> <code style=3D"font-family:monospace,monospace=
">        secure_memzero((char *)val_tmp, strlen(val_tmp));</code></p><p><b=
lockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 =
10px;">Thanks for that=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">So, gerrit 2461 is i=
n=2E  Please rebase, and return to using `string_mod_const()` here=2E</p></=
li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2449?usp=3Demail">change 2449</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702=
ba267e3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2449 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Tue, 22 Dec 2026 22:13:51 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: Yes </div>
<div style=3D"display:none"> Comment-In-Reply-To: Hansae=
m Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Comme=
nt-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body=
></html>
--Xbe0ViAzDsI=--


--===============6893359602840117554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6893359602840117554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6893359602840117554==--

