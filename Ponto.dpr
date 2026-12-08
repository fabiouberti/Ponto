program Ponto;

uses
  Vcl.Forms,
  Ponto.View.Principal in 'source\Ponto.View.Principal.pas' {FPrincipal},
  Ponto.Model.Dao in 'source\Ponto.Model.Dao.pas' {DAO: TDataModule},
  Ponto.Model.Entidades.Interfaces in 'source\Ponto.Model.Entidades.Interfaces.pas',
  Ponto.Model.Entidade.Batida in 'source\Ponto.Model.Entidade.Batida.pas',
  Ponto.View.Batida in 'source\Ponto.View.Batida.pas' {FViewBatida},
  Ponto.View.Padrao in 'source\Ponto.View.Padrao.pas' {FViewPadrao},
  Ponto.View.Empresa in 'source\Ponto.View.Empresa.pas' {FViewEmpresa},
  Ponto.View.Projeto in 'source\Ponto.View.Projeto.pas' {FViewProjeto},
  Ponto.View.Login in 'source\Ponto.View.Login.pas' {FViewLogin},
  Ponto.Model.Entidade.SessaoUsuario in 'source\Ponto.Model.Entidade.SessaoUsuario.pas',
  Ponto.Modelo.Batida in 'source\Ponto.Modelo.Batida.pas',
  Ponto.Constantes in 'source\Ponto.Constantes.pas',
  Ponto.Utils in 'source\Ponto.Utils.pas',
  Ponto.View.Pessoa in 'source\Ponto.View.Pessoa.pas' {FViewPessoa},
  Ponto.Modelo.Pessoa in 'source\Modelo\Ponto.Modelo.Pessoa.pas',
  uModelo.Base in 'source\Modelo\uModelo.Base.pas',
  Ponto.Repository in 'source\Ponto.Repository.pas',
  Ponto.Modelo.Empresa in 'source\Modelo\Ponto.Modelo.Empresa.pas',
  Ponto.View.Funcionario in 'source\Ponto.View.Funcionario.pas' {FViewFuncionario},
  uView.Base in 'source\uView.Base.pas' {FViewBase},
  Ponto.View.Busca in 'source\Ponto.View.Busca.pas' {FViewSearch};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDAO, DAO);
  Application.CreateForm(TFPrincipal, FPrincipal);
  Application.CreateForm(TFViewPessoa, FViewPessoa);
  Application.CreateForm(TFViewFuncionario, FViewFuncionario);
  Application.CreateForm(TFViewBase, FViewBase);
  Application.CreateForm(TFViewSearch, FViewSearch);
  Application.Run;
end.
